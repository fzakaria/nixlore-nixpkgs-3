From: "dddenis" <dddenis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: TexturePacker
Date: Sat, 29 Feb 2020 11:00:37 +0000
Message-ID: <81362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81362
X-GitHub-Login: dddenis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
TexturePacker - Utility for creating optimized sprite sheets.

**Metadata**

* homepage URL: https://www.codeandweb.com/texturepacker
* source URL: https://www.codeandweb.com/download/texturepacker/5.3.0/TexturePacker-5.3.0-ubuntu64.deb
* license: unfree
* platforms: linux

Here is what I have so far:
```nix
{ dbus, dpkg, glib, fetchurl, fontconfig, krb5, libGL, libxkbcommon
, mkDerivation, stdenv, xorg, zlib }:

let version = "5.3.0";

in mkDerivation {
  pname = "texturepacker";
  inherit version;

  system = "x86_64-linux";

  src = fetchurl {
    url =
      "https://www.codeandweb.com/download/texturepacker/${version}/TexturePacker-${version}-ubuntu64.deb";
    sha256 = "19ravq5p19azqrggnz23d70ivqnksq5xza5wlqcizs1sf421vzam";
  };

  nativeBuildInputs = [ dpkg ];

  dontUnpack = true;

  installPhase = ''
    mkdir -p $out
    dpkg -x $src $out
    mv -v $out/usr/* $out
    rm -rf $out/usr
  '';

  dontPatchELF = true;
  dontStrip = true;
  dontWrapQtApps = true;

  preFixup = let
    libPath = stdenv.lib.makeLibraryPath [
      dbus
      fontconfig
      glib
      krb5
      libGL
      libxkbcommon
      stdenv.cc.cc.lib
      xorg.libX11
      zlib
    ];
  in ''
    patchelf \
      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
      "$out/lib/texturepacker/TexturePacker_"

    wrapQtApp \
      "$out/lib/texturepacker/TexturePacker_" \
      --prefix LD_LIBRARY_PATH : ${libPath} \
      --prefix QT_DEBUG_PLUGINS : 1
  '';
}
```
CLI works, while GUI segfaults:
```
WARNING: CPU random generator seem to be failing, disable hardware random number generation
WARNING: RDRND generated: 0xffffffff 0xffffffff 0xffffffff 0xffffffff
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/r3clmnwi505aqb772ck8iljy7r7lwz4g-qtwayland-5.12.6-bin/lib/qt-5.12.6/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/r3clmnwi505aqb772ck8iljy7r7lwz4g-qtwayland-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqwayland-egl.so"
Found metadata in lib /nix/store/r3clmnwi505aqb772ck8iljy7r7lwz4g-qtwayland-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqwayland-egl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-egl"
        ]
    },
    "archreq": 0,
    "className": "QWaylandEglPlatformIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("wayland-egl")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/r3clmnwi505aqb772ck8iljy7r7lwz4g-qtwayland-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqwayland-generic.so"
Found metadata in lib /nix/store/r3clmnwi505aqb772ck8iljy7r7lwz4g-qtwayland-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqwayland-generic.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland"
        ]
    },
    "archreq": 0,
    "className": "QWaylandIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("wayland")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/r3clmnwi505aqb772ck8iljy7r7lwz4g-qtwayland-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqwayland-xcomposite-egl.so"
Found metadata in lib /nix/store/r3clmnwi505aqb772ck8iljy7r7lwz4g-qtwayland-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqwayland-xcomposite-egl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-xcomposite-egl"
        ]
    },
    "archreq": 0,
    "className": "QWaylandXCompositeEglPlatformIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("wayland-xcomposite-egl")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/r3clmnwi505aqb772ck8iljy7r7lwz4g-qtwayland-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqwayland-xcomposite-glx.so"
Found metadata in lib /nix/store/r3clmnwi505aqb772ck8iljy7r7lwz4g-qtwayland-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqwayland-xcomposite-glx.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-xcomposite-glx"
        ]
    },
    "archreq": 0,
    "className": "QWaylandXCompositeGlxPlatformIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("wayland-xcomposite-glx")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/1qdjffwprmi0dw9mvwpj1y25syx28pqb-qtdeclarative-5.12.6-bin/lib/qt-5.12.6/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/d6zbg0wg7byi0ivfn3kyg6ybx33qfx4q-qtsvg-5.12.6-bin/lib/qt-5.12.6/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqeglfs.so"
Found metadata in lib /nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqeglfs.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "eglfs"
        ]
    },
    "archreq": 0,
    "className": "QEglFSIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("eglfs")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqlinuxfb.so"
Found metadata in lib /nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqlinuxfb.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "linuxfb"
        ]
    },
    "archreq": 0,
    "className": "QLinuxFbIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("linuxfb")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqminimal.so"
Found metadata in lib /nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqminimal.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "minimal"
        ]
    },
    "archreq": 0,
    "className": "QMinimalIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("minimal")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqminimalegl.so"
Found metadata in lib /nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqminimalegl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "minimalegl"
        ]
    },
    "archreq": 0,
    "className": "QMinimalEglIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("minimalegl")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqoffscreen.so"
Found metadata in lib /nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqoffscreen.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "offscreen"
        ]
    },
    "archreq": 0,
    "className": "QOffscreenIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("offscreen")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqvnc.so"
Found metadata in lib /nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqvnc.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "vnc"
        ]
    },
    "archreq": 0,
    "className": "QVncIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("vnc")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqxcb.so"
Found metadata in lib /nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqxcb.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "xcb"
        ]
    },
    "archreq": 0,
    "className": "QXcbIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("xcb")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqeglfs.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqeglfs.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "eglfs"
        ]
    },
    "archreq": 0,
    "className": "QEglFSIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("eglfs")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqlinuxfb.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqlinuxfb.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "linuxfb"
        ]
    },
    "archreq": 0,
    "className": "QLinuxFbIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("linuxfb")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqminimal.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqminimal.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "minimal"
        ]
    },
    "archreq": 0,
    "className": "QMinimalIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("minimal")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqminimalegl.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqminimalegl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "minimalegl"
        ]
    },
    "archreq": 0,
    "className": "QMinimalEglIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("minimalegl")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqoffscreen.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqoffscreen.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "offscreen"
        ]
    },
    "archreq": 0,
    "className": "QOffscreenIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("offscreen")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqvnc.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqvnc.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "vnc"
        ]
    },
    "archreq": 0,
    "className": "QVncIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("vnc")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqwayland-egl.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqwayland-egl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-egl"
        ]
    },
    "archreq": 0,
    "className": "QWaylandEglPlatformIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("wayland-egl")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqwayland-generic.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqwayland-generic.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland"
        ]
    },
    "archreq": 0,
    "className": "QWaylandIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("wayland")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqwayland-xcomposite-egl.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqwayland-xcomposite-egl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-xcomposite-egl"
        ]
    },
    "archreq": 0,
    "className": "QWaylandXCompositeEglPlatformIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("wayland-xcomposite-egl")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqwayland-xcomposite-glx.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqwayland-xcomposite-glx.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-xcomposite-glx"
        ]
    },
    "archreq": 0,
    "className": "QWaylandXCompositeGlxPlatformIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("wayland-xcomposite-glx")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqxcb.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforms/libqxcb.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "xcb"
        ]
    },
    "archreq": 0,
    "className": "QXcbIntegrationPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("xcb")
loaded library "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforms/libqxcb.so"
Cannot load library Xcursor: (Xcursor: cannot open shared object file: No such file or directory)
Cannot load library Xcursor: (Xcursor: cannot open shared object file: No such file or directory)
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/r3clmnwi505aqb772ck8iljy7r7lwz4g-qtwayland-5.12.6-bin/lib/qt-5.12.6/plugins/platformthemes" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/1qdjffwprmi0dw9mvwpj1y25syx28pqb-qtdeclarative-5.12.6-bin/lib/qt-5.12.6/plugins/platformthemes" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/d6zbg0wg7byi0ivfn3kyg6ybx33qfx4q-qtsvg-5.12.6-bin/lib/qt-5.12.6/plugins/platformthemes" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platformthemes" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platformthemes/libqgtk3.so"
Found metadata in lib /nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platformthemes/libqgtk3.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformThemeFactoryInterface.5.1",
    "MetaData": {
        "Keys": [
            "gtk3"
        ]
    },
    "archreq": 0,
    "className": "QGtk3ThemePlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("gtk3")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platformthemes/libqxdgdesktopportal.so"
Found metadata in lib /nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platformthemes/libqxdgdesktopportal.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformThemeFactoryInterface.5.1",
    "MetaData": {
        "Keys": [
            "xdgdesktopportal",
            "flatpak",
            "snap"
        ]
    },
    "archreq": 0,
    "className": "QXdgDesktopPortalThemePlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("xdgdesktopportal", "flatpak", "snap")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platformthemes" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/r3clmnwi505aqb772ck8iljy7r7lwz4g-qtwayland-5.12.6-bin/lib/qt-5.12.6/plugins/platforminputcontexts" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/1qdjffwprmi0dw9mvwpj1y25syx28pqb-qtdeclarative-5.12.6-bin/lib/qt-5.12.6/plugins/platforminputcontexts" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/d6zbg0wg7byi0ivfn3kyg6ybx33qfx4q-qtsvg-5.12.6-bin/lib/qt-5.12.6/plugins/platforminputcontexts" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforminputcontexts" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforminputcontexts/libcomposeplatforminputcontextplugin.so"
Found metadata in lib /nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforminputcontexts/libcomposeplatforminputcontextplugin.so, metadata=
{
    "IID": "org.qt-project.Qt.QPlatformInputContextFactoryInterface.5.1",
    "MetaData": {
        "Keys": [
            "compose",
            "xim"
        ]
    },
    "archreq": 0,
    "className": "QComposePlatformInputContextPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("compose", "xim")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so"
Found metadata in lib /nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so, metadata=
{
    "IID": "org.qt-project.Qt.QPlatformInputContextFactoryInterface.5.1",
    "MetaData": {
        "Keys": [
            "ibus"
        ]
    },
    "archreq": 0,
    "className": "QIbusPlatformInputContextPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("ibus")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforminputcontexts" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforminputcontexts/libcomposeplatforminputcontextplugin.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforminputcontexts/libcomposeplatforminputcontextplugin.so, metadata=
{
    "IID": "org.qt-project.Qt.QPlatformInputContextFactoryInterface.5.1",
    "MetaData": {
        "Keys": [
            "compose",
            "xim"
        ]
    },
    "archreq": 0,
    "className": "QComposePlatformInputContextPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("compose", "xim")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforminputcontexts/libibusplatforminputcontextplugin.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/platforminputcontexts/libibusplatforminputcontextplugin.so, metadata=
{
    "IID": "org.qt-project.Qt.QPlatformInputContextFactoryInterface.5.1",
    "MetaData": {
        "Keys": [
            "ibus"
        ]
    },
    "archreq": 0,
    "className": "QIbusPlatformInputContextPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("ibus")
loaded library "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/platforminputcontexts/libcomposeplatforminputcontextplugin.so"
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/r3clmnwi505aqb772ck8iljy7r7lwz4g-qtwayland-5.12.6-bin/lib/qt-5.12.6/plugins/styles" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/1qdjffwprmi0dw9mvwpj1y25syx28pqb-qtdeclarative-5.12.6-bin/lib/qt-5.12.6/plugins/styles" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/d6zbg0wg7byi0ivfn3kyg6ybx33qfx4q-qtsvg-5.12.6-bin/lib/qt-5.12.6/plugins/styles" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/styles" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/styles" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/r3clmnwi505aqb772ck8iljy7r7lwz4g-qtwayland-5.12.6-bin/lib/qt-5.12.6/plugins/iconengines" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/1qdjffwprmi0dw9mvwpj1y25syx28pqb-qtdeclarative-5.12.6-bin/lib/qt-5.12.6/plugins/iconengines" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/d6zbg0wg7byi0ivfn3kyg6ybx33qfx4q-qtsvg-5.12.6-bin/lib/qt-5.12.6/plugins/iconengines" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/d6zbg0wg7byi0ivfn3kyg6ybx33qfx4q-qtsvg-5.12.6-bin/lib/qt-5.12.6/plugins/iconengines/libqsvgicon.so"
Found metadata in lib /nix/store/d6zbg0wg7byi0ivfn3kyg6ybx33qfx4q-qtsvg-5.12.6-bin/lib/qt-5.12.6/plugins/iconengines/libqsvgicon.so, metadata=
{
    "IID": "org.qt-project.Qt.QIconEngineFactoryInterface",
    "MetaData": {
        "Keys": [
            "svg",
            "svgz",
            "svg.gz"
        ]
    },
    "archreq": 0,
    "className": "QSvgIconPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("svg", "svgz", "svg.gz")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/iconengines" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/iconengines" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/iconengines/libqsvgicon.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/iconengines/libqsvgicon.so, metadata=
{
    "IID": "org.qt-project.Qt.QIconEngineFactoryInterface",
    "MetaData": {
        "Keys": [
            "svg",
            "svgz",
            "svg.gz"
        ]
    },
    "archreq": 0,
    "className": "QSvgIconPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("svg", "svgz", "svg.gz")
loaded library "/nix/store/d6zbg0wg7byi0ivfn3kyg6ybx33qfx4q-qtsvg-5.12.6-bin/lib/qt-5.12.6/plugins/iconengines/libqsvgicon.so"
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/r3clmnwi505aqb772ck8iljy7r7lwz4g-qtwayland-5.12.6-bin/lib/qt-5.12.6/plugins/imageformats" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/1qdjffwprmi0dw9mvwpj1y25syx28pqb-qtdeclarative-5.12.6-bin/lib/qt-5.12.6/plugins/imageformats" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/d6zbg0wg7byi0ivfn3kyg6ybx33qfx4q-qtsvg-5.12.6-bin/lib/qt-5.12.6/plugins/imageformats" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/d6zbg0wg7byi0ivfn3kyg6ybx33qfx4q-qtsvg-5.12.6-bin/lib/qt-5.12.6/plugins/imageformats/libqsvg.so"
Found metadata in lib /nix/store/d6zbg0wg7byi0ivfn3kyg6ybx33qfx4q-qtsvg-5.12.6-bin/lib/qt-5.12.6/plugins/imageformats/libqsvg.so, metadata=
{
    "IID": "org.qt-project.Qt.QImageIOHandlerFactoryInterface",
    "MetaData": {
        "Keys": [
            "svg",
            "svgz"
        ],
        "MimeTypes": [
            "image/svg+xml",
            "image/svg+xml-compressed"
        ]
    },
    "archreq": 0,
    "className": "QSvgPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("svg", "svgz")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/imageformats" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/imageformats/libqgif.so"
Found metadata in lib /nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/imageformats/libqgif.so, metadata=
{
    "IID": "org.qt-project.Qt.QImageIOHandlerFactoryInterface",
    "MetaData": {
        "Keys": [
            "gif"
        ],
        "MimeTypes": [
            "image/gif"
        ]
    },
    "archreq": 0,
    "className": "QGifPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("gif")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/imageformats/libqico.so"
Found metadata in lib /nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/imageformats/libqico.so, metadata=
{
    "IID": "org.qt-project.Qt.QImageIOHandlerFactoryInterface",
    "MetaData": {
        "Keys": [
            "ico",
            "cur"
        ],
        "MimeTypes": [
            "image/vnd.microsoft.icon",
            "image/vnd.microsoft.icon"
        ]
    },
    "archreq": 0,
    "className": "QICOPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("ico", "cur")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/imageformats/libqjpeg.so"
Found metadata in lib /nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/imageformats/libqjpeg.so, metadata=
{
    "IID": "org.qt-project.Qt.QImageIOHandlerFactoryInterface",
    "MetaData": {
        "Keys": [
            "jpg",
            "jpeg"
        ],
        "MimeTypes": [
            "image/jpeg",
            "image/jpeg"
        ]
    },
    "archreq": 0,
    "className": "QJpegPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("jpg", "jpeg")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqgif.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqgif.so, metadata=
{
    "IID": "org.qt-project.Qt.QImageIOHandlerFactoryInterface",
    "MetaData": {
        "Keys": [
            "gif"
        ],
        "MimeTypes": [
            "image/gif"
        ]
    },
    "archreq": 0,
    "className": "QGifPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("gif")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqicns.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqicns.so, metadata=
{
    "IID": "org.qt-project.Qt.QImageIOHandlerFactoryInterface",
    "MetaData": {
        "Keys": [
            "icns"
        ],
        "MimeTypes": [
            "image/x-icns"
        ]
    },
    "archreq": 0,
    "className": "QICNSPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("icns")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqico.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqico.so, metadata=
{
    "IID": "org.qt-project.Qt.QImageIOHandlerFactoryInterface",
    "MetaData": {
        "Keys": [
            "ico",
            "cur"
        ],
        "MimeTypes": [
            "image/vnd.microsoft.icon",
            "image/vnd.microsoft.icon"
        ]
    },
    "archreq": 0,
    "className": "QICOPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("ico", "cur")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqjpeg.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqjpeg.so, metadata=
{
    "IID": "org.qt-project.Qt.QImageIOHandlerFactoryInterface",
    "MetaData": {
        "Keys": [
            "jpg",
            "jpeg"
        ],
        "MimeTypes": [
            "image/jpeg",
            "image/jpeg"
        ]
    },
    "archreq": 0,
    "className": "QJpegPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("jpg", "jpeg")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqsvg.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqsvg.so, metadata=
{
    "IID": "org.qt-project.Qt.QImageIOHandlerFactoryInterface",
    "MetaData": {
        "Keys": [
            "svg",
            "svgz"
        ],
        "MimeTypes": [
            "image/svg+xml",
            "image/svg+xml-compressed"
        ]
    },
    "archreq": 0,
    "className": "QSvgPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("svg", "svgz")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqtga.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqtga.so, metadata=
{
    "IID": "org.qt-project.Qt.QImageIOHandlerFactoryInterface",
    "MetaData": {
        "Keys": [
            "tga"
        ],
        "MimeTypes": [
            "image/x-tga"
        ]
    },
    "archreq": 0,
    "className": "QTgaPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("tga")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqtiff.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqtiff.so, metadata=
{
    "IID": "org.qt-project.Qt.QImageIOHandlerFactoryInterface",
    "MetaData": {
        "Keys": [
            "tiff",
            "tif"
        ],
        "MimeTypes": [
            "image/tiff",
            "image/tiff"
        ]
    },
    "archreq": 0,
    "className": "QTiffPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("tiff", "tif")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqwbmp.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqwbmp.so, metadata=
{
    "IID": "org.qt-project.Qt.QImageIOHandlerFactoryInterface",
    "MetaData": {
        "Keys": [
            "wbmp"
        ],
        "MimeTypes": [
            "image/vnd.wap.wbmp"
        ]
    },
    "archreq": 0,
    "className": "QWbmpPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("wbmp")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqwebp.so"
Found metadata in lib /nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqwebp.so, metadata=
{
    "IID": "org.qt-project.Qt.QImageIOHandlerFactoryInterface",
    "MetaData": {
        "Keys": [
            "webp"
        ],
        "MimeTypes": [
            "image/webp"
        ]
    },
    "archreq": 0,
    "className": "QWebpPlugin",
    "debug": false,
    "version": 331264
}


Got keys from plugin meta data ("webp")
loaded library "/nix/store/d6zbg0wg7byi0ivfn3kyg6ybx33qfx4q-qtsvg-5.12.6-bin/lib/qt-5.12.6/plugins/imageformats/libqsvg.so"
loaded library "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/imageformats/libqgif.so"
loaded library "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/imageformats/libqico.so"
loaded library "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/imageformats/libqjpeg.so"
loaded library "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqicns.so"
loaded library "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqtga.so"
loaded library "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqtiff.so"
loaded library "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqwbmp.so"
loaded library "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/imageformats/libqwebp.so"
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/r3clmnwi505aqb772ck8iljy7r7lwz4g-qtwayland-5.12.6-bin/lib/qt-5.12.6/plugins/bearer" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/1qdjffwprmi0dw9mvwpj1y25syx28pqb-qtdeclarative-5.12.6-bin/lib/qt-5.12.6/plugins/bearer" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/d6zbg0wg7byi0ivfn3kyg6ybx33qfx4q-qtsvg-5.12.6-bin/lib/qt-5.12.6/plugins/bearer" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/bearer" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/bearer/libqconnmanbearer.so"
Found metadata in lib /nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/bearer/libqconnmanbearer.so, metadata=
{
    "IID": "org.qt-project.Qt.QBearerEngineFactoryInterface",
    "MetaData": {
        "Keys": [
            "connman"
        ]
    },
    "archreq": 0,
    "className": "QConnmanEnginePlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("connman")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/bearer/libqgenericbearer.so"
Found metadata in lib /nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/bearer/libqgenericbearer.so, metadata=
{
    "IID": "org.qt-project.Qt.QBearerEngineFactoryInterface",
    "MetaData": {
        "Keys": [
            "generic"
        ]
    },
    "archreq": 0,
    "className": "QGenericEnginePlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("generic")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/bearer/libqnmbearer.so"
Found metadata in lib /nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/bearer/libqnmbearer.so, metadata=
{
    "IID": "org.qt-project.Qt.QBearerEngineFactoryInterface",
    "MetaData": {
        "Keys": [
            "networkmanager"
        ]
    },
    "archreq": 0,
    "className": "QNetworkManagerEnginePlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("networkmanager")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/a8d09cvlx6d6s24d8xcajknqsccqfypk-texturepacker-5.3.0/lib/texturepacker/bearer" ...
loaded library "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/bearer/libqconnmanbearer.so"
loaded library "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/bearer/libqgenericbearer.so"
loaded library "/nix/store/hcp0zi2yb3mx4niywgjci2liw3nbrmdy-qtbase-5.12.6-bin/lib/qt-5.12.6/plugins/bearer/libqnmbearer.so"
./result/bin/TexturePackerGUI: line 4: 21822 Segmentation fault      (core dumped) $dirname/TexturePacker_ --gui "$@"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81362
