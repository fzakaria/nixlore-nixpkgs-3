From: "LinArcX" <LinArcX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot access qt examples
Date: Mon, 15 Apr 2019 08:44:56 +0000
Message-ID: <59581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59581
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If you run qt-creator in nix-shell or direnv you can't see any project in examples tab in qt creator.

### Steps to reproduce

install direnv and create shell.nix in the root of your project and paste these lines into it:
```
{ pkgs ? import <nixpkgs> {} }:
  pkgs.mkShell {
    buildInputs = [
                    pkgs.qt5.full
                    pkgs.gcc
                    pkgs.qt5.qtquickcontrols2
                    pkgs.qt5.qtquickcontrols
                    pkgs.qtcreator
                    pkgs.qt5.qtdoc
                    pkgs.clang-analyzer
                    pkgs.clang-tools
                  ];
}
```
and then run qtcretor.

Also i tested it with nix-shell with same behavior:

nix-shell -p qt5Full -p qtcreator --run qtcreator

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.33, NixOS, 19.09pre174426.acbdaa569f4 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre174426.acbdaa569f4"`
 - channels(linarcx): `"nixos-19.09pre174426.acbdaa569f4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Output of qtdiag
```
Qt 5.12.0 (x86_64-little_endian-lp64 shared (dynamic) release build; by GCC 7.4.0) on "xcb" 
OS: NixOS 19.09pre174426.acbdaa569f4 (Loris) [linux version 4.19.33]

Architecture: x86_64; features: SSE2 SSE3 SSSE3 SSE4.1 SSE4.2 AVX

Environment:
  QMAKE="/nix/store/sj25s075byn18r5m3m5dz7y8lxnpgd2c-qtbase-5.12.0-dev/bin/qmake"
  QMAKEMODULES="/mkspecs:/mkspecs:/mkspecs:/mkspecs:/mkspecs"
  QMAKEPATH="/nix/store/vqqr52v7jgrnlmwrvsi7ar54733fd9x2-qt-full-5.12.0:/nix/store/zgjh9fimcyfh82bllc275jxvzf0iynd3-qtquickcontrols2-5.12.0-dev:/nix/store/dhv5l0d45nrq07z6zqwis3ilrnz441fl-qtdeclarative-5.12.0-dev:/nix/store/sj25s075byn18r5m3m5dz7y8lxnpgd2c-qtbase-5.12.0-dev:/nix/store/mi8wgxbrpfp8y8plql90sfg0qqmr4w0h-qtsvg-5.12.0-dev"
  QTWEBKIT_PLUGIN_PATH="/home/linarcx/.nix-profile/lib/mozilla/plugins/:/nix/var/nix/profiles/default/lib/mozilla/plugins/:/run/current-system/sw/lib/mozilla/plugins/:/etc/profiles/per-user/linarcx/lib/mozilla/plugins/"
  QT_PLUGIN_PATH="/home/linarcx/.nix-profile/lib/qt4/plugins:/home/linarcx/.nix-profile/lib/kde4/plugins:/nix/var/nix/profiles/default/lib/qt4/plugins:/nix/var/nix/profiles/default/lib/kde4/plugins:/run/current-system/sw/lib/qt4/plugins:/run/current-system/sw/lib/kde4/plugins:/etc/profiles/per-user/linarcx/lib/qt4/plugins:/etc/profiles/per-user/linarcx/lib/kde4/plugins"

Features: QT_NO_EXCEPTIONS

Library info:
  PrefixPath: /nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
  DocumentationPath: /nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0/share/doc/qt-5.12
  HeadersPath: /nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0/include
  LibrariesPath: /nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0/lib
  LibraryExecutablesPath: /nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0/libexec
  BinariesPath: /nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0/bin
  PluginsPath: /nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0/lib/qt-5.12/plugins
  ImportsPath: /nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0/imports
  Qml2ImportsPath: /nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0/lib/qt-5.12/qml
  ArchDataPath: /nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
  DataPath: /nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0
  TranslationsPath: /nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0/translations
  ExamplesPath: /nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0/examples
  TestsPath: /nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0/tests
  SettingsPath: /nix/store/0xl6z46rffkb526dwx0a0ki1rhwv67w3-qtbase-5.12.0/etc/xdg

Standard paths [*...* denote writable entry]:
  DesktopLocation: "Desktop" */home/linarcx/Desktop*
  DocumentsLocation: "Documents" */home/linarcx/Documents*
  FontsLocation: "Fonts" */home/linarcx/.local/share/fonts* /home/linarcx/.fonts
  ApplicationsLocation: "Applications" */home/linarcx/.local/share/applications* /run/opengl-driver/share/applications /run/opengl-driver-32/share/applications /home/linarcx/.nix-profile/share/applications /nix/var/nix/profiles/default/share/applications /run/current-system/sw/share/applications /etc/profiles/per-user/linarcx/share/applications
  MusicLocation: "Music" */home/linarcx/Music*
  MoviesLocation: "Movies" */home/linarcx/Videos*
  PicturesLocation: "Pictures" */home/linarcx/Pictures*
  TempLocation: "Temporary Directory" */run/user/1000*
  HomeLocation: "Home" */home/linarcx*
  AppLocalDataLocation: "Application Data" */home/linarcx/.local/share/QtProject/qtdiag* /run/opengl-driver/share/QtProject/qtdiag /run/opengl-driver-32/share/QtProject/qtdiag /home/linarcx/.nix-profile/share/QtProject/qtdiag /nix/var/nix/profiles/default/share/QtProject/qtdiag /run/current-system/sw/share/QtProject/qtdiag /etc/profiles/per-user/linarcx/share/QtProject/qtdiag
  CacheLocation: "Cache" */home/linarcx/.cache/QtProject/qtdiag*
  GenericDataLocation: "Shared Data" */home/linarcx/.local/share* /run/opengl-driver/share /run/opengl-driver-32/share /home/linarcx/.nix-profile/share /nix/var/nix/profiles/default/share /run/current-system/sw/share /etc/profiles/per-user/linarcx/share
  RuntimeLocation: "Runtime" */run/user/1000*
  ConfigLocation: "Configuration" */home/linarcx/.config* /home/linarcx/.nix-profile/etc/xdg /nix/var/nix/profiles/default/etc/xdg /run/current-system/sw/etc/xdg /etc/profiles/per-user/linarcx/etc/xdg
  DownloadLocation: "Download" */home/linarcx/Downloads*
  GenericCacheLocation: "Shared Cache" */home/linarcx/.cache*
  GenericConfigLocation: "Shared Configuration" */home/linarcx/.config* /home/linarcx/.nix-profile/etc/xdg /nix/var/nix/profiles/default/etc/xdg /run/current-system/sw/etc/xdg /etc/profiles/per-user/linarcx/etc/xdg
  AppDataLocation: "Application Data" */home/linarcx/.local/share/QtProject/qtdiag* /run/opengl-driver/share/QtProject/qtdiag /run/opengl-driver-32/share/QtProject/qtdiag /home/linarcx/.nix-profile/share/QtProject/qtdiag /nix/var/nix/profiles/default/share/QtProject/qtdiag /run/current-system/sw/share/QtProject/qtdiag /etc/profiles/per-user/linarcx/share/QtProject/qtdiag
  AppConfigLocation: "Application Configuration" */home/linarcx/.config/QtProject/qtdiag* /home/linarcx/.nix-profile/etc/xdg/QtProject/qtdiag /nix/var/nix/profiles/default/etc/xdg/QtProject/qtdiag /run/current-system/sw/etc/xdg/QtProject/qtdiag /etc/profiles/per-user/linarcx/etc/xdg/QtProject/qtdiag

File selectors (increasing order of precedence):
  en_US unix linux nixos

Network:
  Using "OpenSSL 1.0.2r  26 Feb 2019", version: 0x1000212f

Platform capabilities: ThreadedPixmaps OpenGL WindowMasks MultipleWindows ForeignWindows NonFullScreenWindows NativeWidgets WindowManagement SyncState RasterGLSurface SwitchableWidgetComposition

Style hints:
  mouseDoubleClickInterval: 400
  mousePressAndHoldInterval: 800
  startDragDistance: 10
  startDragTime: 500
  startDragVelocity: 0
  keyboardInputInterval: 400
  keyboardAutoRepeatRate: 30
  cursorFlashTime: 1000
  showIsFullScreen: 0
  showIsMaximized: 0
  passwordMaskDelay: 0
  passwordMaskCharacter: U+25CF
  fontSmoothingGamma: 1.7
  useRtlExtensions: 0
  setFocusOnTouchRelease: 0
  tabFocusBehavior: Qt::TabFocusAllControls 
  singleClickActivation: 0

Additional style hints (QPlatformIntegration):
  ReplayMousePressOutsidePopup: 0

Theme:
  Platforms requested : unknown,generic
            available : gtk3,snap,flatpak,xdgdesktopportal
  Styles requested    : Fusion,Windows
         available    : Windows,Fusion
  System font         : "Sans Serif" 9

Fonts:
  General font : "Sans Serif" 9
  Fixed font   : "monospace" 9
  Title font   : "" 12
  Smallest font: "" 12

Palette:
  QPalette::WindowText: #ff000000
  QPalette::Button: #ffefefef
  QPalette::Light: #ffffffff
  QPalette::Midlight: #ffcbcbcb
  QPalette::Dark: #ff9f9f9f
  QPalette::Mid: #ffb8b8b8
  QPalette::Text: #ff000000
  QPalette::BrightText: #ffffffff
  QPalette::ButtonText: #ff000000
  QPalette::Base: #ffffffff
  QPalette::Window: #ffefefef
  QPalette::Shadow: #ff767676
  QPalette::Highlight: #ff308cc6
  QPalette::HighlightedText: #ffffffff
  QPalette::Link: #ff0000ff
  QPalette::LinkVisited: #ffff00ff
  QPalette::AlternateBase: #fff7f7f7
  QPalette::NoRole: #ff000000
  QPalette::ToolTipBase: #ffffffdc
  QPalette::ToolTipText: #ff000000
  QPalette::PlaceholderText: #80000000

Screens: 1, High DPI scaling: inactive
# 0 "LVDS1" Depth: 24 Primary: yes
  Manufacturer: LGD
  Model: 
  Serial number: 
  Geometry: 1366x768+0+0 Available: 1366x768+0+0
  Physical size: 340x190 mm  Refresh: 59 Hz Power state: 0
  Physical DPI: 102.048,102.669 Logical DPI: 96.1119,96.0946 Subpixel_None
  DevicePixelRatio: 1 Pixel density: 1
  Primary orientation: 2 Orientation: 2 Native orientation: 0 OrientationUpdateMask: 0

LibGL Vendor: Intel Open Source Technology Center
Renderer: Mesa DRI Intel(R) Sandybridge Mobile 
Version: 3.0 Mesa 18.3.4
Shading language: 1.30
Format: Version: 3.0 Profile: 0 Swap behavior: 0 Buffer size (RGB): 8,8,8
Profile: None (QOpenGLFunctions_3_0)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59581
