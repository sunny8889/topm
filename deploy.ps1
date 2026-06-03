param(
  [Parameter(Mandatory=$true)]
  [string]$RepoUrl
)

Write-Host "=== VideoParser 部署脚本 ===" -ForegroundColor Cyan
Write-Host ""

Write-Host "1. 构建项目..." -ForegroundColor Yellow
npm run build

if ($LASTEXITCODE -ne 0) {
  Write-Host "构建失败！" -ForegroundColor Red
  exit 1
}

Write-Host "构建成功！" -ForegroundColor Green
Write-Host ""

Write-Host "2. 切换到gh-pages分支..." -ForegroundColor Yellow
try {
  git checkout gh-pages
} catch {
  git checkout -b gh-pages
}

Write-Host ""
Write-Host "3. 将dist目录内容复制到根目录..." -ForegroundColor Yellow
Get-ChildItem -Path . -Exclude dist,.git | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
Copy-Item -Path dist\* -Destination . -Recurse -Force
Remove-Item -Path dist -Recurse -Force -ErrorAction SilentlyContinue

Write-Host ""
Write-Host "4. 提交并推送..." -ForegroundColor Yellow
git add -A
git commit -m "Deploy to GitHub Pages"
git push -f $RepoUrl gh-pages

Write-Host ""
Write-Host "部署完成！" -ForegroundColor Green
Write-Host ""
Write-Host "请确保：" -ForegroundColor Cyan
Write-Host "1. 已在public/CNAME文件中配置你的域名"
Write-Host "2. 已在腾讯云DNS中配置CNAME记录指向 yourusername.github.io"
Write-Host "3. 在GitHub仓库设置中启用GitHub Pages"
