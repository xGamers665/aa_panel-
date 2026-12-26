@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo Проверка наличия .NET SDK...
dotnet --version >nul 2>&1
if errorlevel 1 (
    echo [ОШИБКА] .NET SDK не найден! Установите .NET 8.0 SDK с сайта Microsoft.
    pause
    exit /b 1
)

echo Загрузка пакетов и сборка ArcheAgeAdminPanel.exe...
dotnet publish ArcheAgeAdminPanel.csproj -c Release -r win-x64 --self-contained true -p:PublishSingleFile=true -p:IncludeNativeLibrariesForSelfExtract=true -o ".\Publish"

if errorlevel 1 (
    echo.
    echo [ОШИБКА] Сборка завершилась с ошибкой. Проверьте текст выше.
    pause
    exit /b 1
)

echo.
echo [ГОТОВО] Бинарник создан: %~dp0Publish\ArcheAgeAdminPanel.exe
explorer "%~dp0Publish"
pause
