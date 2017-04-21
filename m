From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plamashell does not load correctly [latest 17.03]
Date: Fri, 21 Apr 2017 12:41:35 +0000
Message-ID: <25087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25087
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Plasmashell fails to start. The logs (full log below) show the following error, which I am guessing is the culprit:

   "Error loading QML file.\n20: plugin cannot be loaded for module \"QtQuick.Layouts\": The plugin '/nix/store/1h5wgm6f3p9i95964nr1gg9fq0jvqhnm-qtdeclarative-5.8.0/lib/qt5/qml/QtQuick/Layouts/libqquicklayoutsplugin.so' uses incompatible Qt library. (5.8.0) [release]\n"

### Steps to reproduce

Login with "plama 5" as environment. An error box appears, warning "All shell packages missing".

Running "plasmashell" on a terminal produces the log below.


## Technical details

* System: 
17.03.1015.5d611adde6 (Gorilla)
* Nix version:
nix-env (Nix) 1.11.8
* Nixpkgs version: 
"17.03.1015.5d611adde6"

## Full log

    Couldn't start kglobalaccel from org.kde.kglobalaccel.service: QDBusError("org.freedesktop.DBus.Error.Spawn.ChildSignaled", "Process org.kde.kglobalaccel received signal 6")
    Failed to connect to the kglobalaccel daemon QDBusError("org.freedesktop.DBus.Error.Spawn.ChildSignaled", "Process org.kde.kglobalaccel received signal 6")
    kf5.kcoreaddons.desktopparser: Could not locate service type file kservicetypes5/plasma-popupapplet.desktop, tried ("/home/luispedro/.local/share", "/nix/store/rj7893690p8k3a0kagww7bbl0qp18is8-kde-application/share", "/nix/store/hkc4x3w1phr3csl5jls4mhj3kwx8l88a-gtk+3-3.22.8/share/gsettings-schemas/gtk+3-3.22.8", "/run/opengl-driver/share", "/home/luispedro/.nix-profile/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
    kf5.kcoreaddons.desktopparser: Could not locate service type file kservicetypes5/plasma-popupapplet.desktop, tried ("/home/luispedro/.local/share", "/nix/store/rj7893690p8k3a0kagww7bbl0qp18is8-kde-application/share", "/nix/store/hkc4x3w1phr3csl5jls4mhj3kwx8l88a-gtk+3-3.22.8/share/gsettings-schemas/gtk+3-3.22.8", "/run/opengl-driver/share", "/home/luispedro/.nix-profile/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
    Failed to connect to the kglobalaccel daemon QDBusError("org.freedesktop.DBus.Error.Spawn.ChildSignaled", "Process org.kde.kglobalaccel received signal 6")
    Failed to connect to the kglobalaccel daemon QDBusError("org.freedesktop.DBus.Error.Spawn.ChildSignaled", "Process org.kde.kglobalaccel received signal 6")
    Icon theme "oxygen" not found.
    kf5.kcoreaddons.desktopparser: Could not locate service type file kservicetypes5/plasma-popupapplet.desktop, tried ("/home/luispedro/.local/share", "/nix/store/rj7893690p8k3a0kagww7bbl0qp18is8-kde-application/share", "/nix/store/hkc4x3w1phr3csl5jls4mhj3kwx8l88a-gtk+3-3.22.8/share/gsettings-schemas/gtk+3-3.22.8", "/run/opengl-driver/share", "/home/luispedro/.nix-profile/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
    kf5.kcoreaddons.desktopparser: Could not locate service type file kservicetypes5/plasma-popupapplet.desktop, tried ("/home/luispedro/.local/share", "/nix/store/rj7893690p8k3a0kagww7bbl0qp18is8-kde-application/share", "/nix/store/hkc4x3w1phr3csl5jls4mhj3kwx8l88a-gtk+3-3.22.8/share/gsettings-schemas/gtk+3-3.22.8", "/run/opengl-driver/share", "/home/luispedro/.nix-profile/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
    kf5.kcoreaddons.desktopparser: Could not locate service type file kservicetypes5/plasma-popupapplet.desktop, tried ("/home/luispedro/.local/share", "/nix/store/rj7893690p8k3a0kagww7bbl0qp18is8-kde-application/share", "/nix/store/hkc4x3w1phr3csl5jls4mhj3kwx8l88a-gtk+3-3.22.8/share/gsettings-schemas/gtk+3-3.22.8", "/run/opengl-driver/share", "/home/luispedro/.nix-profile/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
    Failed to connect to the kglobalaccel daemon QDBusError("org.freedesktop.DBus.Error.Spawn.ChildSignaled", "Process org.kde.kglobalaccel received signal 6")
    kf5.kcoreaddons.desktopparser: Could not locate service type file kservicetypes5/plasma-popupapplet.desktop, tried ("/home/luispedro/.local/share", "/nix/store/rj7893690p8k3a0kagww7bbl0qp18is8-kde-application/share", "/nix/store/hkc4x3w1phr3csl5jls4mhj3kwx8l88a-gtk+3-3.22.8/share/gsettings-schemas/gtk+3-3.22.8", "/run/opengl-driver/share", "/home/luispedro/.nix-profile/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
    kf5.kcoreaddons.desktopparser: Could not locate service type file kservicetypes5/plasma-popupapplet.desktop, tried ("/home/luispedro/.local/share", "/nix/store/rj7893690p8k3a0kagww7bbl0qp18is8-kde-application/share", "/nix/store/hkc4x3w1phr3csl5jls4mhj3kwx8l88a-gtk+3-3.22.8/share/gsettings-schemas/gtk+3-3.22.8", "/run/opengl-driver/share", "/home/luispedro/.nix-profile/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
    kf5.kcoreaddons.desktopparser: Could not locate service type file kservicetypes5/plasma-popupapplet.desktop, tried ("/home/luispedro/.local/share", "/nix/store/rj7893690p8k3a0kagww7bbl0qp18is8-kde-application/share", "/nix/store/hkc4x3w1phr3csl5jls4mhj3kwx8l88a-gtk+3-3.22.8/share/gsettings-schemas/gtk+3-3.22.8", "/run/opengl-driver/share", "/home/luispedro/.nix-profile/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
    Recreating ksycoca file ("/home/luispedro/.cache/ksycoca5_en_WDMFnOvfFuTmSBg6L_WiyBYYy8Q=", version 303)
    kf5.kservice.sycoca: Parse error in  "/home/luispedro/.config/menus/applications-merged/xdg-desktop-menu-dummy.menu" , line  1 , col  1 :  "unexpected end of file"
    Menu "applications-kmenuedit.menu" not found.
    Saving
    kf5.kcoreaddons.desktopparser: Could not locate service type file kservicetypes5/plasma-popupapplet.desktop, tried ("/home/luispedro/.local/share", "/nix/store/rj7893690p8k3a0kagww7bbl0qp18is8-kde-application/share", "/nix/store/hkc4x3w1phr3csl5jls4mhj3kwx8l88a-gtk+3-3.22.8/share/gsettings-schemas/gtk+3-3.22.8", "/run/opengl-driver/share", "/home/luispedro/.nix-profile/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
    kf5.kcoreaddons.desktopparser: Could not locate service type file kservicetypes5/plasma-popupapplet.desktop, tried ("/home/luispedro/.local/share", "/nix/store/rj7893690p8k3a0kagww7bbl0qp18is8-kde-application/share", "/nix/store/hkc4x3w1phr3csl5jls4mhj3kwx8l88a-gtk+3-3.22.8/share/gsettings-schemas/gtk+3-3.22.8", "/run/opengl-driver/share", "/home/luispedro/.nix-profile/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
    kf5.kcoreaddons.desktopparser: Could not locate service type file kservicetypes5/plasma-popupapplet.desktop, tried ("/home/luispedro/.local/share", "/nix/store/rj7893690p8k3a0kagww7bbl0qp18is8-kde-application/share", "/nix/store/hkc4x3w1phr3csl5jls4mhj3kwx8l88a-gtk+3-3.22.8/share/gsettings-schemas/gtk+3-3.22.8", "/run/opengl-driver/share", "/home/luispedro/.nix-profile/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
    Failed to connect to the kglobalaccel daemon QDBusError("org.freedesktop.DBus.Error.Spawn.ChildSignaled", "Process org.kde.kglobalaccel received signal 6")
    Failed to connect to the kglobalaccel daemon QDBusError("org.freedesktop.DBus.Error.Spawn.ChildSignaled", "Process org.kde.kglobalaccel received signal 6")
    Failed to connect to the kglobalaccel daemon QDBusError("org.freedesktop.DBus.Error.Spawn.ChildSignaled", "Process org.kde.kglobalaccel received signal 6")
    "file:///nix/store/6zylxl6qnx8ky0xw1b7asrpnqhfr4gn5-plasma-desktop-5.8.6/share/plasma/shells/org.kde.plasma.desktop/contents/applet/AppletError.qml" 
    "Error loading QML file.\n20: plugin cannot be loaded for module \"QtQuick.Layouts\": The plugin '/nix/store/1h5wgm6f3p9i95964nr1gg9fq0jvqhnm-qtdeclarative-5.8.0/lib/qt5/qml/QtQuick/Layouts/libqquicklayoutsplugin.so' uses incompatible Qt library. (5.8.0) [release]\n"
    "file:///nix/store/6zylxl6qnx8ky0xw1b7asrpnqhfr4gn5-plasma-desktop-5.8.6/share/plasma/shells/org.kde.plasma.desktop/contents/applet/AppletError.qml" 
    "Error loading QML file.\n20: plugin cannot be loaded for module \"QtQuick.Layouts\": The plugin '/nix/store/1h5wgm6f3p9i95964nr1gg9fq0jvqhnm-qtdeclarative-5.8.0/lib/qt5/qml/QtQuick/Layouts/libqquicklayoutsplugin.so' uses incompatible Qt library. (5.8.0) [release]\n"
    QQmlComponent: Component is not ready
    "file:///nix/store/6zylxl6qnx8ky0xw1b7asrpnqhfr4gn5-plasma-desktop-5.8.6/share/plasma/packages/org.kde.desktoptoolbox/contents/ui/ToolBoxRoot.qml" 
    "Error loading QML file.\n105: Type ToolBoxItem unavailable\n22: plugin cannot be loaded for module \"QtQuick.Layouts\": The plugin '/nix/store/1h5wgm6f3p9i95964nr1gg9fq0jvqhnm-qtdeclarative-5.8.0/lib/qt5/qml/QtQuick/Layouts/libqquicklayoutsplugin.so' uses incompatible Qt library. (5.8.0) [release]\n"
    kf5.kcoreaddons.desktopparser: Could not locate service type file kservicetypes5/plasma-popupapplet.desktop, tried ("/home/luispedro/.local/share", "/nix/store/rj7893690p8k3a0kagww7bbl0qp18is8-kde-application/share", "/nix/store/hkc4x3w1phr3csl5jls4mhj3kwx8l88a-gtk+3-3.22.8/share/gsettings-schemas/gtk+3-3.22.8", "/run/opengl-driver/share", "/home/luispedro/.nix-profile/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
    kf5.kcoreaddons.desktopparser: Could not locate service type file kservicetypes5/plasma-popupapplet.desktop, tried ("/home/luispedro/.local/share", "/nix/store/rj7893690p8k3a0kagww7bbl0qp18is8-kde-application/share", "/nix/store/hkc4x3w1phr3csl5jls4mhj3kwx8l88a-gtk+3-3.22.8/share/gsettings-schemas/gtk+3-3.22.8", "/run/opengl-driver/share", "/home/luispedro/.nix-profile/share", "/nix/var/nix/profiles/default/share", "/run/current-system/sw/share")
    "file:///nix/store/6zylxl6qnx8ky0xw1b7asrpnqhfr4gn5-plasma-desktop-5.8.6/share/plasma/shells/org.kde.plasma.desktop/contents/views/Panel.qml" 
    "Error loading QML file.\n20: plugin cannot be loaded for module \"QtQuick.Layouts\": The plugin '/nix/store/1h5wgm6f3p9i95964nr1gg9fq0jvqhnm-qtdeclarative-5.8.0/lib/qt5/qml/QtQuick/Layouts/libqquicklayoutsplugin.so' uses incompatible Qt library. (5.8.0) [release]\n"
    Could not set containment property on rootObject
    "file:///nix/store/6zylxl6qnx8ky0xw1b7asrpnqhfr4gn5-plasma-desktop-5.8.6/share/plasma/shells/org.kde.plasma.desktop/contents/views/Panel.qml" 
    "Error loading QML file.\n20: plugin cannot be loaded for module \"QtQuick.Layouts\": The plugin '/nix/store/1h5wgm6f3p9i95964nr1gg9fq0jvqhnm-qtdeclarative-5.8.0/lib/qt5/qml/QtQuick/Layouts/libqquicklayoutsplugin.so' uses incompatible Qt library. (5.8.0) [release]\n"
    Could not set containment property on rootObject

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25087
