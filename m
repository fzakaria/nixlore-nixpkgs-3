From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teamspeak_client is broken in master
Date: Sun, 11 Mar 2018 11:04:11 +0000
Message-ID: <36793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36793
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Teamspeak client is broken in master.

### Steps to reproduce

```
cd /tmp
nix-build -A teamspeak_client https://github.com/NixOS/nixpkgs/archive/master.tar.gz
QT_DEBUG_PLUGINS=1 /tmp/result/bin/ts3client
```

ts3client fails to start.
I tried with different `super.libsForQt5*.callPackage` namely `56`, `59` and `510`.

Could you help me find a workaround/fix in order to make it start again?
First off, I'm not that familiar with the QT universe, so I don't really get what's wrong.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 18.03pre130932.cc4677c36ee (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos, overlay-personal"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

## Logs

```
QCoreApplication::applicationDirPath: Please instantiate the QApplication object first
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/pyy85kqjlqywddpq82myg92sjk5d88bf-kitty-0.8.0/lib/qt-5.10/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/8k2gd7g44m9pf3s4p5jihdhnf9khjzzx-imagemagick-6.9.9-34/lib/qt-5.10/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/iidhkkf0xrkz3rvmv4i4dbv1fz4jby7p-xsel-unstable-2016-09-02/lib/qt-5.10/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/eeva/lib/qt-5.10/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/wrappers/lib/qt-5.10/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/etc/profiles/per-user/eeva/lib/qt-5.10/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/eeva/.nix-profile/lib/qt-5.10/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() looking at "/home/eeva/.nix-profile/lib/qt-5.10/plugins/platforms/libqminimal.so"
Found metadata in lib /nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/platforms/libqminimal.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "minimal"
        ]
    },
    "className": "QMinimalIntegrationPlugin",
    "debug": false,
    "version": 330241
}


Got keys from plugin meta data ("minimal")
QFactoryLoader::QFactoryLoader() looking at "/home/eeva/.nix-profile/lib/qt-5.10/plugins/platforms/libqoffscreen.so"
Found metadata in lib /nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/platforms/libqoffscreen.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "offscreen"
        ]
    },
    "className": "QOffscreenIntegrationPlugin",
    "debug": false,
    "version": 330241
}


Got keys from plugin meta data ("offscreen")
QFactoryLoader::QFactoryLoader() looking at "/home/eeva/.nix-profile/lib/qt-5.10/plugins/platforms/libqvnc.so"
Found metadata in lib /nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/platforms/libqvnc.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "vnc"
        ]
    },
    "className": "QVncIntegrationPlugin",
    "debug": false,
    "version": 330241
}


Got keys from plugin meta data ("vnc")
QFactoryLoader::QFactoryLoader() looking at "/home/eeva/.nix-profile/lib/qt-5.10/plugins/platforms/libqxcb.so"
Found metadata in lib /nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/platforms/libqxcb.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "xcb"
        ]
    },
    "className": "QXcbIntegrationPlugin",
    "debug": false,
    "version": 330241
}


Got keys from plugin meta data ("xcb")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/var/nix/profiles/default/lib/qt-5.10/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/current-system/sw/lib/qt-5.10/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.10/plugins/platforms/libqminimal.so"
Got keys from plugin meta data ("minimal")
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.10/plugins/platforms/libqoffscreen.so"
Got keys from plugin meta data ("offscreen")
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.10/plugins/platforms/libqvnc.so"
Got keys from plugin meta data ("vnc")
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.10/plugins/platforms/libqxcb.so"
Got keys from plugin meta data ("xcb")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/platforms/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/platforms" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/platforms/libqxcb.so"
Found metadata in lib /nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/platforms/libqxcb.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "xcb"
        ]
    },
    "className": "QXcbIntegrationPlugin",
    "debug": false,
    "version": 329217
}


Got keys from plugin meta data ("xcb")
loaded library "/nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/platforms/libqxcb.so"
loaded library "/nix/store/s90cwafgcj1i62qml9jrnav9sf0hn1nx-libXcursor-1.1.15/lib/libXcursor"
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/pyy85kqjlqywddpq82myg92sjk5d88bf-kitty-0.8.0/lib/qt-5.10/plugins/xcbglintegrations" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/8k2gd7g44m9pf3s4p5jihdhnf9khjzzx-imagemagick-6.9.9-34/lib/qt-5.10/plugins/xcbglintegrations" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/iidhkkf0xrkz3rvmv4i4dbv1fz4jby7p-xsel-unstable-2016-09-02/lib/qt-5.10/plugins/xcbglintegrations" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/eeva/lib/qt-5.10/plugins/xcbglintegrations" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/wrappers/lib/qt-5.10/plugins/xcbglintegrations" ...
QFactoryLoader::QFactoryLoader() checking directory path "/etc/profiles/per-user/eeva/lib/qt-5.10/plugins/xcbglintegrations" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/eeva/.nix-profile/lib/qt-5.10/plugins/xcbglintegrations" ...
QFactoryLoader::QFactoryLoader() looking at "/home/eeva/.nix-profile/lib/qt-5.10/plugins/xcbglintegrations/libqxcb-egl-integration.so"
Found metadata in lib /nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/xcbglintegrations/libqxcb-egl-integration.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.Xcb.QXcbGlIntegrationFactoryInterface.5.5",
    "MetaData": {
        "Keys": [
            "xcb_egl"
        ]
    },
    "className": "QXcbEglIntegrationPlugin",
    "debug": false,
    "version": 330241
}


Got keys from plugin meta data ("xcb_egl")
QFactoryLoader::QFactoryLoader() looking at "/home/eeva/.nix-profile/lib/qt-5.10/plugins/xcbglintegrations/libqxcb-glx-integration.so"
Found metadata in lib /nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/xcbglintegrations/libqxcb-glx-integration.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.Xcb.QXcbGlIntegrationFactoryInterface.5.5",
    "MetaData": {
        "Keys": [
            "xcb_glx"
        ]
    },
    "className": "QXcbGlxIntegrationPlugin",
    "debug": false,
    "version": 330241
}


Got keys from plugin meta data ("xcb_glx")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/var/nix/profiles/default/lib/qt-5.10/plugins/xcbglintegrations" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/current-system/sw/lib/qt-5.10/plugins/xcbglintegrations" ...
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.10/plugins/xcbglintegrations/libqxcb-egl-integration.so"
Got keys from plugin meta data ("xcb_egl")
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.10/plugins/xcbglintegrations/libqxcb-glx-integration.so"
Got keys from plugin meta data ("xcb_glx")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/platforms/xcbglintegrations" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/xcbglintegrations" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/xcbglintegrations/libqxcb-egl-integration.so"
Found metadata in lib /nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/xcbglintegrations/libqxcb-egl-integration.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.Xcb.QXcbGlIntegrationFactoryInterface.5.5",
    "MetaData": {
        "Keys": [
            "xcb_egl"
        ]
    },
    "className": "QXcbEglIntegrationPlugin",
    "debug": false,
    "version": 329217
}


Got keys from plugin meta data ("xcb_egl")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/xcbglintegrations/libqxcb-glx-integration.so"
Found metadata in lib /nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/xcbglintegrations/libqxcb-glx-integration.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.Xcb.QXcbGlIntegrationFactoryInterface.5.5",
    "MetaData": {
        "Keys": [
            "xcb_glx"
        ]
    },
    "className": "QXcbGlxIntegrationPlugin",
    "debug": false,
    "version": 329217
}


Got keys from plugin meta data ("xcb_glx")
loaded library "/nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/xcbglintegrations/libqxcb-glx-integration.so"
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/pyy85kqjlqywddpq82myg92sjk5d88bf-kitty-0.8.0/lib/qt-5.10/plugins/platformthemes" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/8k2gd7g44m9pf3s4p5jihdhnf9khjzzx-imagemagick-6.9.9-34/lib/qt-5.10/plugins/platformthemes" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/iidhkkf0xrkz3rvmv4i4dbv1fz4jby7p-xsel-unstable-2016-09-02/lib/qt-5.10/plugins/platformthemes" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/eeva/lib/qt-5.10/plugins/platformthemes" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/wrappers/lib/qt-5.10/plugins/platformthemes" ...
QFactoryLoader::QFactoryLoader() checking directory path "/etc/profiles/per-user/eeva/lib/qt-5.10/plugins/platformthemes" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/eeva/.nix-profile/lib/qt-5.10/plugins/platformthemes" ...
QFactoryLoader::QFactoryLoader() looking at "/home/eeva/.nix-profile/lib/qt-5.10/plugins/platformthemes/libqgtk3.so"
Found metadata in lib /nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/platformthemes/libqgtk3.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformThemeFactoryInterface.5.1",
    "MetaData": {
        "Keys": [
            "gtk3"
        ]
    },
    "className": "QGtk3ThemePlugin",
    "debug": false,
    "version": 330241
}


Got keys from plugin meta data ("gtk3")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/var/nix/profiles/default/lib/qt-5.10/plugins/platformthemes" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/current-system/sw/lib/qt-5.10/plugins/platformthemes" ...
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.10/plugins/platformthemes/libqgtk3.so"
Got keys from plugin meta data ("gtk3")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/platforms/platformthemes" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/platformthemes" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/pyy85kqjlqywddpq82myg92sjk5d88bf-kitty-0.8.0/lib/qt-5.10/plugins/platforminputcontexts" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/8k2gd7g44m9pf3s4p5jihdhnf9khjzzx-imagemagick-6.9.9-34/lib/qt-5.10/plugins/platforminputcontexts" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/iidhkkf0xrkz3rvmv4i4dbv1fz4jby7p-xsel-unstable-2016-09-02/lib/qt-5.10/plugins/platforminputcontexts" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/eeva/lib/qt-5.10/plugins/platforminputcontexts" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/wrappers/lib/qt-5.10/plugins/platforminputcontexts" ...
QFactoryLoader::QFactoryLoader() checking directory path "/etc/profiles/per-user/eeva/lib/qt-5.10/plugins/platforminputcontexts" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/eeva/.nix-profile/lib/qt-5.10/plugins/platforminputcontexts" ...
QFactoryLoader::QFactoryLoader() looking at "/home/eeva/.nix-profile/lib/qt-5.10/plugins/platforminputcontexts/libcomposeplatforminputcontextplugin.so"
Found metadata in lib /nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/platforminputcontexts/libcomposeplatforminputcontextplugin.so, metadata=
{
    "IID": "org.qt-project.Qt.QPlatformInputContextFactoryInterface.5.1",
    "MetaData": {
        "Keys": [
            "compose",
            "xim"
        ]
    },
    "className": "QComposePlatformInputContextPlugin",
    "debug": false,
    "version": 330241
}


Got keys from plugin meta data ("compose", "xim")
QFactoryLoader::QFactoryLoader() looking at "/home/eeva/.nix-profile/lib/qt-5.10/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so"
Found metadata in lib /nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so, metadata=
{
    "IID": "org.qt-project.Qt.QPlatformInputContextFactoryInterface.5.1",
    "MetaData": {
        "Keys": [
            "ibus"
        ]
    },
    "className": "QIbusPlatformInputContextPlugin",
    "debug": false,
    "version": 330241
}


Got keys from plugin meta data ("ibus")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/var/nix/profiles/default/lib/qt-5.10/plugins/platforminputcontexts" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/current-system/sw/lib/qt-5.10/plugins/platforminputcontexts" ...
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.10/plugins/platforminputcontexts/libcomposeplatforminputcontextplugin.so"
Got keys from plugin meta data ("compose", "xim")
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.10/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so"
Got keys from plugin meta data ("ibus")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/platforms/platforminputcontexts" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/platforminputcontexts" ...
loaded library "/nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/platforminputcontexts/libcomposeplatforminputcontextplugin.so"
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/pyy85kqjlqywddpq82myg92sjk5d88bf-kitty-0.8.0/lib/qt-5.10/plugins/styles" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/8k2gd7g44m9pf3s4p5jihdhnf9khjzzx-imagemagick-6.9.9-34/lib/qt-5.10/plugins/styles" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/iidhkkf0xrkz3rvmv4i4dbv1fz4jby7p-xsel-unstable-2016-09-02/lib/qt-5.10/plugins/styles" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/eeva/lib/qt-5.10/plugins/styles" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/wrappers/lib/qt-5.10/plugins/styles" ...
QFactoryLoader::QFactoryLoader() checking directory path "/etc/profiles/per-user/eeva/lib/qt-5.10/plugins/styles" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/eeva/.nix-profile/lib/qt-5.10/plugins/styles" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/var/nix/profiles/default/lib/qt-5.10/plugins/styles" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/current-system/sw/lib/qt-5.10/plugins/styles" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/platforms/styles" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/styles" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/styles/default.qss"
QElfParser: '/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/styles/default.qss' is not an ELF object
"'/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/styles/default.qss' is not an ELF object" 
         not a plugin
QFactoryLoader::QFactoryLoader() looking at "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/styles/default_chat.qss"
QElfParser: '/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/styles/default_chat.qss' is not an ELF object
"'/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/styles/default_chat.qss' is not an ELF object" 
         not a plugin
QFactoryLoader::QFactoryLoader() looking at "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/styles/default_linux.qss"
QElfParser: '/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/styles/default_linux.qss' is not an ELF object
"'/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/styles/default_linux.qss' is not an ELF object" 
         not a plugin
QFactoryLoader::QFactoryLoader() looking at "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/styles/default_mac.qss"
QElfParser: '/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/styles/default_mac.qss' is not an ELF object
"'/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/styles/default_mac.qss' is not an ELF object" 
         not a plugin
QFactoryLoader::QFactoryLoader() looking at "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/styles/default_vista.qss"
QElfParser: '/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/styles/default_vista.qss' is not an ELF object
"'/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/styles/default_vista.qss' is not an ELF object" 
         not a plugin
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/pyy85kqjlqywddpq82myg92sjk5d88bf-kitty-0.8.0/lib/qt-5.10/plugins/bearer" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/8k2gd7g44m9pf3s4p5jihdhnf9khjzzx-imagemagick-6.9.9-34/lib/qt-5.10/plugins/bearer" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/iidhkkf0xrkz3rvmv4i4dbv1fz4jby7p-xsel-unstable-2016-09-02/lib/qt-5.10/plugins/bearer" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/eeva/lib/qt-5.10/plugins/bearer" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/wrappers/lib/qt-5.10/plugins/bearer" ...
QFactoryLoader::QFactoryLoader() checking directory path "/etc/profiles/per-user/eeva/lib/qt-5.10/plugins/bearer" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/eeva/.nix-profile/lib/qt-5.10/plugins/bearer" ...
QFactoryLoader::QFactoryLoader() looking at "/home/eeva/.nix-profile/lib/qt-5.10/plugins/bearer/libqconnmanbearer.so"
Found metadata in lib /nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/bearer/libqconnmanbearer.so, metadata=
{
    "IID": "org.qt-project.Qt.QBearerEngineFactoryInterface",
    "MetaData": {
        "Keys": [
            "connman"
        ]
    },
    "className": "QConnmanEnginePlugin",
    "debug": false,
    "version": 330241
}


Got keys from plugin meta data ("connman")
QFactoryLoader::QFactoryLoader() looking at "/home/eeva/.nix-profile/lib/qt-5.10/plugins/bearer/libqgenericbearer.so"
Found metadata in lib /nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/bearer/libqgenericbearer.so, metadata=
{
    "IID": "org.qt-project.Qt.QBearerEngineFactoryInterface",
    "MetaData": {
        "Keys": [
            "generic"
        ]
    },
    "className": "QGenericEnginePlugin",
    "debug": false,
    "version": 330241
}


Got keys from plugin meta data ("generic")
QFactoryLoader::QFactoryLoader() looking at "/home/eeva/.nix-profile/lib/qt-5.10/plugins/bearer/libqnmbearer.so"
Found metadata in lib /nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/bearer/libqnmbearer.so, metadata=
{
    "IID": "org.qt-project.Qt.QBearerEngineFactoryInterface",
    "MetaData": {
        "Keys": [
            "networkmanager"
        ]
    },
    "className": "QNetworkManagerEnginePlugin",
    "debug": false,
    "version": 330241
}


Got keys from plugin meta data ("networkmanager")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/var/nix/profiles/default/lib/qt-5.10/plugins/bearer" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/current-system/sw/lib/qt-5.10/plugins/bearer" ...
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.10/plugins/bearer/libqconnmanbearer.so"
Got keys from plugin meta data ("connman")
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.10/plugins/bearer/libqgenericbearer.so"
Got keys from plugin meta data ("generic")
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.10/plugins/bearer/libqnmbearer.so"
Got keys from plugin meta data ("networkmanager")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/platforms/bearer" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/bearer" ...
loaded library "/nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/bearer/libqconnmanbearer.so"
loaded library "/nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/bearer/libqgenericbearer.so"
loaded library "/nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/bearer/libqnmbearer.so"
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/pyy85kqjlqywddpq82myg92sjk5d88bf-kitty-0.8.0/lib/qt-5.10/plugins/sqldrivers" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/8k2gd7g44m9pf3s4p5jihdhnf9khjzzx-imagemagick-6.9.9-34/lib/qt-5.10/plugins/sqldrivers" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/iidhkkf0xrkz3rvmv4i4dbv1fz4jby7p-xsel-unstable-2016-09-02/lib/qt-5.10/plugins/sqldrivers" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/eeva/lib/qt-5.10/plugins/sqldrivers" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/wrappers/lib/qt-5.10/plugins/sqldrivers" ...
QFactoryLoader::QFactoryLoader() checking directory path "/etc/profiles/per-user/eeva/lib/qt-5.10/plugins/sqldrivers" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/eeva/.nix-profile/lib/qt-5.10/plugins/sqldrivers" ...
QFactoryLoader::QFactoryLoader() looking at "/home/eeva/.nix-profile/lib/qt-5.10/plugins/sqldrivers/libqsqlite.so"
Found metadata in lib /nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/sqldrivers/libqsqlite.so, metadata=
{
    "IID": "org.qt-project.Qt.QSqlDriverFactoryInterface",
    "MetaData": {
        "Keys": [
            "QSQLITE"
        ]
    },
    "className": "QSQLiteDriverPlugin",
    "debug": false,
    "version": 330241
}


Got keys from plugin meta data ("QSQLITE")
QFactoryLoader::QFactoryLoader() looking at "/home/eeva/.nix-profile/lib/qt-5.10/plugins/sqldrivers/libqsqlmysql.so"
Found metadata in lib /nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/sqldrivers/libqsqlmysql.so, metadata=
{
    "IID": "org.qt-project.Qt.QSqlDriverFactoryInterface",
    "MetaData": {
        "Keys": [
            "QMYSQL3",
            "QMYSQL"
        ]
    },
    "className": "QMYSQLDriverPlugin",
    "debug": false,
    "version": 330241
}


Got keys from plugin meta data ("QMYSQL3", "QMYSQL")
QFactoryLoader::QFactoryLoader() looking at "/home/eeva/.nix-profile/lib/qt-5.10/plugins/sqldrivers/libqsqlpsql.so"
Found metadata in lib /nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/sqldrivers/libqsqlpsql.so, metadata=
{
    "IID": "org.qt-project.Qt.QSqlDriverFactoryInterface",
    "MetaData": {
        "Keys": [
            "QPSQL7",
            "QPSQL"
        ]
    },
    "className": "QPSQLDriverPlugin",
    "debug": false,
    "version": 330241
}


Got keys from plugin meta data ("QPSQL7", "QPSQL")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/var/nix/profiles/default/lib/qt-5.10/plugins/sqldrivers" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/current-system/sw/lib/qt-5.10/plugins/sqldrivers" ...
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.10/plugins/sqldrivers/libqsqlite.so"
Got keys from plugin meta data ("QSQLITE")
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.10/plugins/sqldrivers/libqsqlmysql.so"
Got keys from plugin meta data ("QMYSQL3", "QMYSQL")
QFactoryLoader::QFactoryLoader() looking at "/run/current-system/sw/lib/qt-5.10/plugins/sqldrivers/libqsqlpsql.so"
Got keys from plugin meta data ("QPSQL7", "QPSQL")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/platforms/sqldrivers" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/sqldrivers" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/sqldrivers/libqsqlite.so"
Found metadata in lib /nix/store/qmk0v4b9z0d4vdf4npf0qhnz8dpz4kds-teamspeak-client-3.1.8/lib/teamspeak/sqldrivers/libqsqlite.so, metadata=
{
    "IID": "org.qt-project.Qt.QSqlDriverFactoryInterface",
    "MetaData": {
        "Keys": [
            "QSQLITE"
        ]
    },
    "className": "QSQLiteDriverPlugin",
    "debug": false,
    "version": 329217
}


Got keys from plugin meta data ("QSQLITE")
loaded library "/nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/sqldrivers/libqsqlite.so"
Trying to construct an instance of an invalid type, type id: 40571376

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36793
