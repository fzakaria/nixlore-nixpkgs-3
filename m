From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE5 starting slow on unstable
Date: Sat, 04 Jun 2016 11:58:49 +0000
Message-ID: <15632.c223751816@nixpkgs.nixlore.dev>
In-Reply-To: <15632@nixpkgs.nixlore.dev>
References: <15632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15632#issuecomment-223751816
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's slow again for me. Furthermore, I cannot connect to WiFi networks, which seems to be a problem with kwallet as the log suggests. It just suddenly seemed to happen, since the last rebuild was on June 1st. Booting into an older generation doesn't seem to fix it either.
```
-- Logs begin at Tue 2015-12-08 16:44:57 CET, end at Sat 2016-06-04 13:47:33 CEST. --
Jun 04 13:43:01 fr-laptop xsession[1057]: 26
Jun 04 13:43:01 fr-laptop xsession[1057]: 27
Jun 04 13:43:01 fr-laptop xsession[1057]: removed '/home/freddy/.cache/icon-cache.kcache'
Jun 04 13:43:01 fr-laptop xsession[1057]: file:///nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/share/plasma/look-and-feel/org.kde.breeze.desktop/contents/splash/Splash.qml:50:13: QML Image: Binding loop detected for property "sourceSize.width"
Jun 04 13:43:02 fr-laptop xsession[1057]: Loading stage  "initial" 229
Jun 04 13:43:02 fr-laptop xsession[1057]: startkde: Starting up...
Jun 04 13:43:02 fr-laptop xsession[1057]: Connecting to deprecated signal QDBusConnectionInterface::serviceOwnerChanged(QString,QString,QString)
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/h6p680mx0qkpbhsmngd28mis7x8zn65c-kio-5.22.0/lib/qt5/plugins/kf5/kded/proxyscout.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/lbc31lmk6y6brl8vlssj3id3y3yc5rz8-kdelibs4support-5.22.0/lib/qt5/plugins/kf5/kded/networkstatus.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/lib/qt5/plugins/kf5/kded/ksysguard.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/xpwc6v647dr7jlq6ncr48blwm5as4akv-plasma-desktop-5.6.4/lib/qt5/plugins/kf5/kded/device_automounter.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/lib/qt5/plugins/kf5/kded/remotedirnotify.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/lib/qt5/plugins/kf5/kded/statusnotifierwatcher.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/lib/qt5/plugins/kf5/kded/soliduiserver.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/ka1x028lh1x73q6jr6kvmqnmf11b77f7-khotkeys-5.6.4/lib/qt5/plugins/kf5/kded/khotkeys.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/lib/qt5/plugins/kf5/kded/appmenu.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/xpwc6v647dr7jlq6ncr48blwm5as4akv-plasma-desktop-5.6.4/lib/qt5/plugins/kf5/kded/keyboard.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/9g3v3vd2prayczm02rkbclwvpwmwwkr4-kio-extras-16.04.1/lib/qt5/plugins/kf5/kded/recentdocumentsnotifier.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/jhph9lq1cijvpk221cl0jdhf09qfljiv-plasma-nm-5.6.4/lib/qt5/plugins/kf5/kded/networkmanagement.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/9g3v3vd2prayczm02rkbclwvpwmwwkr4-kio-extras-16.04.1/lib/qt5/plugins/kf5/kded/networkwatcher.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/cgqy15pqsms0r5gxbvrk4nhap7wb17jg-baloo-5.22.0/lib/qt5/plugins/kf5/kded/baloosearchmodule.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/lib/qt5/plugins/kf5/kded/desktopnotifier.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/ihc7js4rd4nrjn9dspmw9wr2yp58v1dw-kscreen-5.6.4/lib/qt5/plugins/kf5/kded/kscreen.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/4q768z463ksf7kbq6kz08qyykq4n414q-bluedevil-5.6.4/lib/qt5/plugins/kf5/kded/bluedevil.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/lib/qt5/plugins/kf5/kded/solidautoeject.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/lib/qt5/plugins/kf5/kded/ktimezoned.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/lib/qt5/plugins/kf5/kded/freespacenotifier.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/vl4fhb8mvbcs86cw5nfq378l278qhy4j-powerdevil-5.6.4/lib/qt5/plugins/kf5/kded/powerdevil.so"
Jun 04 13:43:02 fr-laptop xsession[1057]: Initializing  "kded_touchpad" :  "kcminit_touchpad"
Jun 04 13:43:02 fr-laptop xsession[1057]: Width:  3728  height:  3036
Jun 04 13:43:02 fr-laptop xsession[1057]: Approx. resX:  41  resY:  60
Jun 04 13:43:02 fr-laptop xsession[1057]: Touchpad resolution: x:  37  y:  54
Jun 04 13:43:02 fr-laptop xsession[1057]: Final resolution x: 37  y: 54
Jun 04 13:43:02 fr-laptop xsession[1057]: Initializing  "kcm_access" :  "kcminit_access"
Jun 04 13:43:02 fr-laptop xsession[1057]: Initializing  "kcm_kgamma" :  "kcminit_kgamma"
Jun 04 13:43:02 fr-laptop xsession[1057]: Initializing  "kcm_style" :  "kcminit_style"
Jun 04 13:43:02 fr-laptop xsession[1057]: Initializing  "kcm_input" :  "kcminit_mouse"
Jun 04 13:43:02 fr-laptop xsession[1057]: QCoreApplication::arguments: Please instantiate the QApplication object first
Jun 04 13:43:02 fr-laptop xsession[1057]: kbuildsycoca5 running...
Jun 04 13:43:02 fr-laptop xsession[1057]: Reusing existing ksycoca
Jun 04 13:43:02 fr-laptop xsession[1057]: kf5.kcoreaddons.kaboutdata: Could not initialize the equivalent properties of Q*Application: no instance (yet) existing.
Jun 04 13:43:02 fr-laptop xsession[1057]: Recreating ksycoca file ("/home/freddy/.cache/ksycoca5_en_iGen7wYxHsK2KDxXXSuy0XFJusY=", version 303)
Jun 04 13:43:03 fr-laptop xsession[1057]: kf5.kded: found kded module "printmanager" by prepending 'kded_' to the library path, please fix your metadata.
Jun 04 13:43:03 fr-laptop xsession[1057]: 2016-06-04T13:43:03 Checking update-file '/run/current-system/sw/share/kconf_update/disable_kmix.upd' for new updates
Jun 04 13:43:03 fr-laptop xsession[1057]: 2016-06-04T13:43:03 disable_kmix.upd: Found new update 'PlasmaVolume_DisableKMixAutostart'
Jun 04 13:43:03 fr-laptop xsession[1057]: 2016-06-04T13:43:03 disable_kmix.upd: Skipping update 'PlasmaVolume_DisableKMixAutostart'
Jun 04 13:43:03 fr-laptop xsession[1057]: 2016-06-04T13:43:03 disable_kmix.upd: File 'kmixrc' does not exist or empty, skipping
Jun 04 13:43:03 fr-laptop xsession[1057]: 2016-06-04T13:43:03 Checking update-file '/run/current-system/sw/share/kconf_update/gtkbreeze5.5.upd' for new updates
Jun 04 13:43:03 fr-laptop xsession[1057]: 2016-06-04T13:43:03 gtkbreeze5.5.upd: Found new update 'GTKBreeze5.5'
Jun 04 13:43:03 fr-laptop xsession[1057]: 2016-06-04T13:43:03 gtkbreeze5.5.upd:3:'Script=gtkbreeze5.5': Script 'gtkbreeze5.5' not found
Jun 04 13:43:03 fr-laptop xsession[1057]: 2016-06-04T13:43:03 Checking update-file '/run/current-system/sw/share/kconf_update/kde4breeze.upd' for new updates
Jun 04 13:43:03 fr-laptop xsession[1057]: 2016-06-04T13:43:03 kde4breeze.upd: Found new update '5.0KDE4Breeze_2'
Jun 04 13:43:03 fr-laptop xsession[1057]: 2016-06-04T13:43:03 kde4breeze.upd:3:'Script=kde4breeze': Script 'kde4breeze' not found
Jun 04 13:43:03 fr-laptop xsession[1057]: 2016-06-04T13:43:03 Checking update-file '/run/current-system/sw/share/kconf_update/kile.upd' for new updates
Jun 04 13:43:03 fr-laptop xsession[1057]: "Missing \"Version=5\", file '/run/current-system/sw/share/kconf_update/kile.upd' will be skipped."
Jun 04 13:43:03 fr-laptop xsession[1057]: 2016-06-04T13:43:03 Checking update-file '/run/current-system/sw/share/kconf_update/konversation.upd' for new updates
Jun 04 13:43:03 fr-laptop xsession[1057]: "Missing \"Version=5\", file '/run/current-system/sw/share/kconf_update/konversation.upd' will be skipped."
Jun 04 13:43:03 fr-laptop xsession[1057]: 2016-06-04T13:43:03 Checking update-file '/run/current-system/sw/share/kconf_update/krdb_libpathwipe.upd' for new updates
Jun 04 13:43:03 fr-laptop xsession[1057]: "Missing \"Version=5\", file '/run/current-system/sw/share/kconf_update/krdb_libpathwipe.upd' will be skipped."
Jun 04 13:43:03 fr-laptop xsession[1057]: 2016-06-04T13:43:03 Checking update-file '/run/current-system/sw/share/kconf_update/kscreenlocker.upd' for new updates
Jun 04 13:43:03 fr-laptop xsession[1057]: 2016-06-04T13:43:03 kscreenlocker.upd: Found new update '0.1-autolock'
Jun 04 13:43:03 fr-laptop xsession[1057]: 2016-06-04T13:43:03 kscreenlocker.upd: Skipping update '0.1-autolock'
Jun 04 13:43:03 fr-laptop xsession[1057]: powerdevil: Backend loaded, loading core
Jun 04 13:43:03 fr-laptop xsession[1057]: powerdevil: Core loaded, initializing backend
Jun 04 13:43:03 fr-laptop xsession[1057]: powerdevil: Using XRandR
Jun 04 13:43:03 fr-laptop xsession[1057]: powerdevil: Screen brightness value:  4648
Jun 04 13:43:03 fr-laptop xsession[1057]: powerdevil: Screen brightness value max:  4648
Jun 04 13:43:03 fr-laptop xsession[1057]: powerdevil: current screen brightness value:  4648
Jun 04 13:43:03 fr-laptop xsession[1057]: powerdevil: Backend is ready, KDE Power Management system initialized
Jun 04 13:43:03 fr-laptop xsession[1057]: powerdevil: A new battery was detected
Jun 04 13:43:03 fr-laptop xsession[1057]: XSync seems available and ready
Jun 04 13:43:03 fr-laptop xsession[1057]: XSync Inited
Jun 04 13:43:03 fr-laptop xsession[1057]: Supported, init completed
Jun 04 13:43:03 fr-laptop xsession[1057]: powerdevil: Session path: "/org/freedesktop/login1/session/_32"
Jun 04 13:43:03 fr-laptop xsession[1057]: powerdevil: ACTIVE SESSION PATH: "/org/freedesktop/login1/session/_32"
Jun 04 13:43:03 fr-laptop xsession[1057]: powerdevil: Current session is now active
Jun 04 13:43:03 fr-laptop xsession[1057]: powerdevil: fd passing available: true
Jun 04 13:43:03 fr-laptop xsession[1057]: powerdevil: systemd powersave events handling inhibited, descriptor: 18
Jun 04 13:43:03 fr-laptop xsession[1057]: powerdevil: systemd support initialized
Jun 04 13:43:03 fr-laptop xsession[1057]: powerdevil: Got a valid offer for  "DPMSControl"
Jun 04 13:43:03 fr-laptop xsession[1057]: Setting the name of  0x25a0ea0  to  "org.kde.ActivityManager.RunApplication"
Jun 04 13:43:03 fr-laptop xsession[1057]: Setting the name of  0x25bc4b0  to  "org.kde.ActivityManager.ActivityTemplates"
Jun 04 13:43:03 fr-laptop xsession[1057]: Setting the name of  0x25ca280  to  "org.kde.ActivityManager.Resources.Scoring"
Jun 04 13:43:31 fr-laptop xsession[1057]: QXcbConnection: XCB error: 3 (BadWindow), sequence: 5102, resource id: 12582935, major code: 18 (ChangeProperty), minor code: 0
Jun 04 13:43:35 fr-laptop xsession[1057]: Both point size and pixel size set. Using pixel size.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/share/plasma/plasmoids/org.kde.plasma.battery/contents/ui/batterymonitor.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/share/plasma/plasmoids/org.kde.plasma.battery/contents/ui/batterymonitor.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/share/plasma/plasmoids/org.kde.plasma.battery/contents/ui/batterymonitor.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/share/plasma/plasmoids/org.kde.plasma.battery/contents/ui/batterymonitor.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: ST : DBus service  "org.bluez" appeared. Loading  "org.kde.plasma.bluetooth"
Jun 04 13:43:35 fr-laptop xsession[1057]: org.kde.plasma: unversioned plugin detected, may result in instability
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/share/plasma/plasmoids/org.kde.plasma.battery/contents/ui/batterymonitor.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/share/plasma/plasmoids/org.kde.plasma.battery/contents/ui/batterymonitor.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/share/plasma/plasmoids/org.kde.plasma.battery/contents/ui/batterymonitor.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/share/plasma/plasmoids/org.kde.plasma.battery/contents/ui/batterymonitor.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/share/plasma/plasmoids/org.kde.plasma.battery/contents/ui/batterymonitor.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/share/plasma/plasmoids/org.kde.plasma.battery/contents/ui/batterymonitor.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/share/plasma/plasmoids/org.kde.plasma.battery/contents/ui/batterymonitor.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/share/plasma/plasmoids/org.kde.plasma.battery/contents/ui/batterymonitor.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: <Unknown File>: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: <Unknown File>: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: <Unknown File>: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: <Unknown File>: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: WARNING: Cannot find style "Plasma"
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/b683b4s2sp0s3vgiqi1yz74y37ljk3ch-plasma-workspace-5.6.4/share/plasma/plasmoids/org.kde.plasma.systemtray/contents/ui/TaskDelegate.qml:156: TypeError: Cannot read property 'taskItem' of undefined
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/4q768z463ksf7kbq6kz08qyykq4n414q-bluedevil-5.6.4/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/4q768z463ksf7kbq6kz08qyykq4n414q-bluedevil-5.6.4/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/4q768z463ksf7kbq6kz08qyykq4n414q-bluedevil-5.6.4/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/4q768z463ksf7kbq6kz08qyykq4n414q-bluedevil-5.6.4/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: ST : DBus service  "org.freedesktop.NetworkManager" appeared. Loading  "org.kde.plasma.networkmanagement"
Jun 04 13:43:35 fr-laptop xsession[1057]: org.kde.plasma: unversioned plugin detected, may result in instability
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/4q768z463ksf7kbq6kz08qyykq4n414q-bluedevil-5.6.4/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/4q768z463ksf7kbq6kz08qyykq4n414q-bluedevil-5.6.4/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/4q768z463ksf7kbq6kz08qyykq4n414q-bluedevil-5.6.4/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/4q768z463ksf7kbq6kz08qyykq4n414q-bluedevil-5.6.4/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/4q768z463ksf7kbq6kz08qyykq4n414q-bluedevil-5.6.4/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/4q768z463ksf7kbq6kz08qyykq4n414q-bluedevil-5.6.4/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/4q768z463ksf7kbq6kz08qyykq4n414q-bluedevil-5.6.4/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/4q768z463ksf7kbq6kz08qyykq4n414q-bluedevil-5.6.4/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/4q768z463ksf7kbq6kz08qyykq4n414q-bluedevil-5.6.4/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/4q768z463ksf7kbq6kz08qyykq4n414q-bluedevil-5.6.4/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/4q768z463ksf7kbq6kz08qyykq4n414q-bluedevil-5.6.4/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: file:///nix/store/4q768z463ksf7kbq6kz08qyykq4n414q-bluedevil-5.6.4/share/plasma/plasmoids/org.kde.plasma.bluetooth/contents/ui/BluetoothApplet.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: <Unknown File>: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: <Unknown File>: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: <Unknown File>: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: <Unknown File>: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:43:35 fr-laptop xsession[1057]: WARNING: Cannot find style "Plasma"
Jun 04 13:45:29 fr-laptop xsession[1057]: Plasma Shell startup completed
Jun 04 13:45:29 fr-laptop xsession[1057]: Couldn't find node arrow-down. Skipping rendering.
Jun 04 13:45:29 fr-laptop xsession[1057]: Couldn't find node arrow-up. Skipping rendering.
Jun 04 13:45:29 fr-laptop xsession[1057]: Couldn't find node arrow-right. Skipping rendering.
Jun 04 13:45:29 fr-laptop xsession[1057]: Couldn't find node arrow-left. Skipping rendering.
Jun 04 13:45:29 fr-laptop xsession[1057]: org.kde.plasma.pulseaudio: state callback
Jun 04 13:45:29 fr-laptop xsession[1057]: networkmanager-qt: void NetworkManager::NetworkManagerPrivate::propertiesChanged(const QVariantMap&) Unhandled property "Devices"
Jun 04 13:45:29 fr-laptop xsession[1057]: org.kde.plasma.pulseaudio: state callback
Jun 04 13:45:29 fr-laptop xsession[1057]: org.kde.plasma.pulseaudio: context kaput
Jun 04 13:45:30 fr-laptop xsession[1057]: org.kde.plasma.pulseaudio: Attempting connection to PulseAudio sound daemon
Jun 04 13:45:30 fr-laptop xsession[1057]: org.kde.plasma.pulseaudio: state callback
Jun 04 13:45:30 fr-laptop xsession[1057]: org.kde.plasma.pulseaudio: state callback
Jun 04 13:45:30 fr-laptop xsession[1057]: org.kde.plasma.pulseaudio: state callback
Jun 04 13:45:30 fr-laptop xsession[1057]: org.kde.plasma.pulseaudio: ready
Jun 04 13:45:34 fr-laptop xsession[1057]: QXcbConnection: XCB error: 3 (BadWindow), sequence: 18039, resource id: 69206016, major code: 18 (ChangeProperty), minor code: 0
Jun 04 13:45:34 fr-laptop xsession[1057]: QXcbConnection: XCB error: 3 (BadWindow), sequence: 18043, resource id: 69206017, major code: 18 (ChangeProperty), minor code: 0
Jun 04 13:45:35 fr-laptop xsession[1057]: [1312:1341:0604/134535:ERROR:nss_util.cc(839)] After loading Root Certs, loaded==false: NSS error code: -8018
Jun 04 13:45:36 fr-laptop xsession[1057]: Creating the cache for:  "applications:google-chrome.desktop"
Jun 04 13:45:36 fr-laptop xsession[1057]: Already in database?  true
Jun 04 13:45:36 fr-laptop xsession[1057]:       First update :  QDateTime(2016-05-17 10:51:34.000 CEST Qt::TimeSpec(LocalTime))
Jun 04 13:45:36 fr-laptop xsession[1057]:        Last update :  QDateTime(2016-06-04 12:11:46.000 CEST Qt::TimeSpec(LocalTime))
Jun 04 13:45:36 fr-laptop xsession[1057]: After the adjustment
Jun 04 13:45:36 fr-laptop xsession[1057]:      Current score :  38.0219
Jun 04 13:45:36 fr-laptop xsession[1057]:       First update :  QDateTime(2016-05-17 10:51:34.000 CEST Qt::TimeSpec(LocalTime))
Jun 04 13:45:36 fr-laptop xsession[1057]:        Last update :  QDateTime(2016-06-04 12:11:46.000 CEST Qt::TimeSpec(LocalTime))
Jun 04 13:45:36 fr-laptop xsession[1057]: no winId: probably startup task
Jun 04 13:45:36 fr-laptop xsession[1057]: Interval length is  0
Jun 04 13:45:36 fr-laptop xsession[1057]:          New score :  39.0219
Jun 04 13:45:36 fr-laptop xsession[1057]: KActivitiesStats( 0x39567f0 ) ResultModelPrivate::onResultAdded  result added: "applications:google-chrome.desktop" score: 39.0219 last: 1465040734 first: 1463475094
Jun 04 13:45:36 fr-laptop xsession[1057]: KActivitiesStats( 0x3098840 ) ResultModelPrivate::onResultAdded  result added: "applications:google-chrome.desktop" score: 39.0219 last: 1465040734 first: 1463475094
Jun 04 13:45:37 fr-laptop xsession[1057]: file:///nix/store/jhph9lq1cijvpk221cl0jdhf09qfljiv-plasma-nm-5.6.4/share/plasma/plasmoids/org.kde.plasma.networkmanagement/contents/ui/main.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:45:37 fr-laptop xsession[1057]: file:///nix/store/jhph9lq1cijvpk221cl0jdhf09qfljiv-plasma-nm-5.6.4/share/plasma/plasmoids/org.kde.plasma.networkmanagement/contents/ui/main.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:45:38 fr-laptop xsession[1057]: file:///nix/store/jhph9lq1cijvpk221cl0jdhf09qfljiv-plasma-nm-5.6.4/share/plasma/plasmoids/org.kde.plasma.networkmanagement/contents/ui/main.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:45:38 fr-laptop xsession[1057]: file:///nix/store/jhph9lq1cijvpk221cl0jdhf09qfljiv-plasma-nm-5.6.4/share/plasma/plasmoids/org.kde.plasma.networkmanagement/contents/ui/main.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:45:38 fr-laptop xsession[1057]: file:///nix/store/jhph9lq1cijvpk221cl0jdhf09qfljiv-plasma-nm-5.6.4/share/plasma/plasmoids/org.kde.plasma.networkmanagement/contents/ui/main.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:45:38 fr-laptop xsession[1057]: file:///nix/store/jhph9lq1cijvpk221cl0jdhf09qfljiv-plasma-nm-5.6.4/share/plasma/plasmoids/org.kde.plasma.networkmanagement/contents/ui/main.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:45:38 fr-laptop xsession[1057]: file:///nix/store/jhph9lq1cijvpk221cl0jdhf09qfljiv-plasma-nm-5.6.4/share/plasma/plasmoids/org.kde.plasma.networkmanagement/contents/ui/main.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:45:38 fr-laptop xsession[1057]: file:///nix/store/jhph9lq1cijvpk221cl0jdhf09qfljiv-plasma-nm-5.6.4/share/plasma/plasmoids/org.kde.plasma.networkmanagement/contents/ui/main.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:45:38 fr-laptop xsession[1057]: file:///nix/store/jhph9lq1cijvpk221cl0jdhf09qfljiv-plasma-nm-5.6.4/share/plasma/plasmoids/org.kde.plasma.networkmanagement/contents/ui/main.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:45:38 fr-laptop xsession[1057]: file:///nix/store/jhph9lq1cijvpk221cl0jdhf09qfljiv-plasma-nm-5.6.4/share/plasma/plasmoids/org.kde.plasma.networkmanagement/contents/ui/main.qml: QML Plasmoid: Cannot anchor to an item that isn't a parent or sibling.
Jun 04 13:45:39 fr-laptop xsession[1057]: [1312:1336:0604/134539:ERROR:form_field_data.cc(200)] Unknown FormFieldData pickle version 3
Jun 04 13:45:39 fr-laptop xsession[1057]: [1312:1336:0604/134539:ERROR:native_backend_kwallet_x.cc(113)] Failed to deserialize version 8 KWallet entry (realm: https://www.ups.com/)
Jun 04 13:45:41 fr-laptop xsession[1057]: [1312:1336:0604/134541:ERROR:form_field_data.cc(200)] Unknown FormFieldData pickle version 3
Jun 04 13:45:41 fr-laptop xsession[1057]: [1312:1336:0604/134541:ERROR:native_backend_kwallet_x.cc(113)] Failed to deserialize version 8 KWallet entry (realm: https://www.ups.com/)
Jun 04 13:45:41 fr-laptop xsession[1057]: [1312:1336:0604/134541:ERROR:form_field_data.cc(200)] Unknown FormFieldData pickle version 3
Jun 04 13:45:41 fr-laptop xsession[1057]: [1312:1336:0604/134541:ERROR:native_backend_kwallet_x.cc(113)] Failed to deserialize version 8 KWallet entry (realm: https://www.ups.com/)
Jun 04 13:45:41 fr-laptop xsession[1057]: [1312:1336:0604/134541:ERROR:form_field_data.cc(200)] Unknown FormFieldData pickle version 3
Jun 04 13:45:41 fr-laptop xsession[1057]: [1312:1336:0604/134541:ERROR:native_backend_kwallet_x.cc(113)] Failed to deserialize version 8 KWallet entry (realm: https://www.ups.com/)
Jun 04 13:45:42 fr-laptop xsession[1057]: trying to show an empty dialog
Jun 04 13:45:45 fr-laptop xsession[1057]: "Method \"GetAll\" with signature \"s\" on interface \"org.freedesktop.DBus.Properties\" doesn't exist\n"
```
