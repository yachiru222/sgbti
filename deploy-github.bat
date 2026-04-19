@echo off
chcp 65001
cls
echo ==========================================
echo    SGBTI 部署到 GitHub Pages 脚本
echo ==========================================
echo.

REM 检查是否有GitHub账号
echo 步骤1: 你需要有GitHub账号
echo 如果没有，请先去 https://github.com 注册
echo.
pause

REM 创建index.html副本
copy sgbti.html index.html

REM 添加所有文件
git add .

REM 提交
git commit -m "Initial commit: SGBTI test"

echo.
echo ==========================================
echo 步骤2: 在GitHub创建新仓库
echo ==========================================
echo.
echo 请打开 https://github.com/new
echo.
echo 仓库名称建议: sgbti-test
echo 选择 "Public" (公开)
echo 不要勾选 "Initialize this repository with a README"
echo.
echo 创建后，复制仓库的HTTPS链接，格式如:
echo https://github.com/你的用户名/sgbti-test.git
echo.
pause

echo.
set /p repo_url="粘贴仓库链接: "

git branch -M main
git remote add origin %repo_url%
git push -u origin main

echo.
echo ==========================================
echo 步骤3: 开启GitHub Pages
echo ==========================================
echo.
echo 1. 打开你的GitHub仓库页面
echo 2. 点击 Settings (设置)
echo 3. 左侧菜单找到 Pages
echo 4. Source 选择 "Deploy from a branch"
echo 5. Branch 选择 "main", 文件夹选择 "/ (root)"
echo 6. 点击 Save
echo.
echo 等待1-2分钟后，访问:
echo https://你的用户名.github.io/sgbti-test
echo.
pause
