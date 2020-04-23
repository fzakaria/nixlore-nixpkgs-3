From: "shatsky" <shatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma Wayland
Date: Thu, 23 Apr 2020 22:49:26 +0000
Message-ID: <43757.c618710712@nixpkgs.nixlore.dev>
In-Reply-To: <43757@nixpkgs.nixlore.dev>
References: <43757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43757#issuecomment-618710712
X-GitHub-Login: shatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nrdxp same problem here. It's kwin_wayland which fails. With `env QT_DEBUG_PLUGINS=1` this message is preceded with:
```
Found metadata in lib /nix/store/1j0qllx2y9990hv9y5194c5wx7mgb2za-kwin-5.17.5-bin/lib/qt-5.12.7/plugins/platforms/KWinQpaPlugin.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-org.kde.kwin.qpa"
        ]
    },
    "archreq": 0,
    "className": "KWinIntegrationPlugin",
    "debug": false,
    "version": 330752
}
...
loaded library "/nix/store/1j0qllx2y9990hv9y5194c5wx7mgb2za-kwin-5.17.5-bin/lib/qt-5.12.7/plugins/platforms/KWinQpaPlugin.so"
```

`loaded library` suggests that plugin library was successfully located and loaded (but failed to do something). There are no preceding "loaded library" messages, so it's probably not because of a conflict with some other plugin. Nix store path suggests that it's the instance of this plugin library which had been built from the same source with the same toolchain as the kwin_wayland binary (I'm explicitly launching `/nix/store/1j0qllx2y9990hv9y5194c5wx7mgb2za-kwin-5.17.5-bin/bin/kwin_wayland` to avoid any unwanted effects).

I've tracked this error to https://code.qt.io/cgit/qt/qtbase.git/tree/src/gui/kernel/qguiapplication.cpp?h=dev#n1234 . Plugin's class is instantiated via
`QGuiApplicationPrivate::platform_integration = QPlatformIntegrationFactory::create(name, arguments, argc, argv, platformPluginPath);`
If `QGuiApplicationPrivate::platform_integration` pointer is still nullptr after this, program aborts. It can be assumed that whatever Qt library this code is compiled into, Nix guarantees that in runtime it is presented with same instance which kwin_wayland and KWinQpaPlugin.so had been built against.

Regular Qt/KDE apps can be launched under Weston successfully (without Xwayland).

UPDATE I've got it! Look at https://github.com/KDE/kwin/blob/master/plugins/qpa/main.cpp :
`    if (!QCoreApplication::applicationFilePath().endsWith(QLatin1String("kwin_wayland")) && !qEnvironmentVariableIsSet("KWIN_FORCE_OWN_QPA"))`
In NixOS, kwin_wayland binary is renamed to .kwin_wayland-wrapped to make place for kwin_wayland shell script which sets environment with Nix paths. However its platform plugin checks that actual executable name is kwin_wayland to prevent using it for regular Qt programs (see https://blog.martin-graesslin.com/blog/2015/08/a-qt-platform-abstraction-plugin-for-kwin/).
