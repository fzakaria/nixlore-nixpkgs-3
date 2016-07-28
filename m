From: =?utf-8?b?QWRvbGZvIEUuIEdhcmPDrWEgQ2FzdHJv?= <adolfo.garcia.cr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt57: Add Darwin support and other minor changes.
Date: Thu, 28 Jul 2016 03:39:20 +0000
Message-ID: <17328.patch.39878253bc9a@nixpkgs.nixlore.dev>
In-Reply-To: <17328@nixpkgs.nixlore.dev>
References: <17328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17328/commits/39878253bc9a34a2e21a769db36a5a0e31adb88b
X-GitHub-Login: adolfogc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Adds support for Mac OS X (currently only Qt4 version 4.8 is available for Darwin).
- Adds new Qt modules: QtMacExtras, QtQuickControls2, QtSCXML, QtSerialBus.
- Other minor changes:
   - Modifies `maintainers/scripts/generate-qt.sh` to fetch tarballs using TLS.
   - Changes some substituteInPlace instances for grep (otherwise it fails building in Darwin).
   - Builds QtMultimedia with openal support.
   - Builds QtImageFormats with libmng, libwebp and jasper support.
   - Builds Qt using systems double-conversion library.
   - Builds QtConnectivity with bluez support (Linux).
   - Remove line that fixed bison to bison2. It was a workaround to a bug that was fixed with Qt 5.2.0.

Thanks to @ttuegel for all the feedback.
---
 maintainers/scripts/generate-qt.sh            |   2 +-
 .../libraries/qt-5/5.7/default.nix            |  40 +++-
 .../libraries/qt-5/5.7/qtbase/default.nix     | 205 +++++++++++-------
 .../qt-5/5.7/qtbase/xdg-config-dirs.patch     |  27 ++-
 .../libraries/qt-5/5.7/qtconnectivity.nix     |   3 +-
 .../libraries/qt-5/5.7/qtmacextras.nix        |   6 +
 .../libraries/qt-5/5.7/qtmultimedia.nix       |  13 +-
 .../libraries/qt-5/5.7/qtquickcontrols2.nix   |   6 +
 .../libraries/qt-5/5.7/qtscxml.nix            |   6 +
 .../libraries/qt-5/5.7/qtserialbus.nix        |   6 +
 .../qt-5/5.7/qtserialport/default.nix         |   6 +-
 pkgs/top-level/all-packages.nix               |   6 +-
 12 files changed, 217 insertions(+), 109 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-5/5.7/qtmacextras.nix
 create mode 100644 pkgs/development/libraries/qt-5/5.7/qtquickcontrols2.nix
 create mode 100644 pkgs/development/libraries/qt-5/5.7/qtscxml.nix
 create mode 100644 pkgs/development/libraries/qt-5/5.7/qtserialbus.nix

diff --git a/maintainers/scripts/generate-qt.sh b/maintainers/scripts/generate-qt.sh
index a4d79c1aac58..b9bc13f08731 100755
--- a/maintainers/scripts/generate-qt.sh
+++ b/maintainers/scripts/generate-qt.sh
@@ -1,6 +1,6 @@
 #!/bin/sh
 
 ./maintainers/scripts/fetch-kde-qt.sh \
-    http://download.qt.io/official_releases/qt/5.7/5.7.0/submodules/ \
+    https://download.qt.io/official_releases/qt/5.7/5.7.0/submodules/ \
     -A '*.tar.xz' \
     >pkgs/development/libraries/qt-5/5.7/srcs.nix
diff --git a/pkgs/development/libraries/qt-5/5.7/default.nix b/pkgs/development/libraries/qt-5/5.7/default.nix
index aa2cbb921698..4341e16bc507 100644
--- a/pkgs/development/libraries/qt-5/5.7/default.nix
+++ b/pkgs/development/libraries/qt-5/5.7/default.nix
@@ -14,7 +14,8 @@ top-level attribute to `top-level/all-packages.nix`.
 
 */
 
-{ pkgs
+{ pkgs,
+  darwin, fixDarwinDylibNames
 
 # options
 , developerBuild ? false
@@ -27,7 +28,7 @@ with stdenv.lib;
 
 let
 
-  mirror = "http://download.qt.io";
+  mirror = "https://download.qt.io";
   srcs = import ./srcs.nix { inherit (pkgs) fetchurl; inherit mirror; };
 
   qtSubmodule = args:
@@ -40,7 +41,11 @@ let
       name = "${name}-${version}";
       inherit src;
 
+      buildInputs = with stdenv; (args.buildInputs or [])
+        ++ lib.optional isDarwin [ fixDarwinDylibNames ];
+
       propagatedBuildInputs = args.qtInputs ++ (args.propagatedBuildInputs or []);
+
       nativeBuildInputs =
         (args.nativeBuildInputs or [])
         ++ [ pkgs.perl self.qmakeHook ];
@@ -64,11 +69,12 @@ let
 
       qtbase = callPackage ./qtbase {
         inherit (srcs.qtbase) src version;
-        mesa = pkgs.mesa_noglu;
-        harfbuzz = pkgs.harfbuzz-icu;
+        mesa = if stdenv.isLinux then pkgs.mesa_noglu else null;
+        harfbuzz = if stdenv.isLinux then pkgs.harfbuzz-icu else pkgs.harfbuzz;
         cups = if stdenv.isLinux then pkgs.cups else null;
-        # GNOME dependencies are not used unless gtkStyle == true
-        bison = pkgs.bison2; # error: too few arguments to function 'int yylex(...
+        inherit (darwin.apple_sdk.frameworks)
+          CoreGraphics CoreServices CoreText Cocoa OpenGL AppKit Security
+          SystemConfiguration CFNetwork DiskArbitration IOKit;
         inherit developerBuild decryptSslTraffic;
       };
 
@@ -78,12 +84,20 @@ let
       qtgraphicaleffects = callPackage ./qtgraphicaleffects.nix {};
       qtimageformats = callPackage ./qtimageformats.nix {};
       qtlocation = callPackage ./qtlocation.nix {};
+      qtmacextras = callPackage ./qtmacextras.nix {};
       qtmultimedia = callPackage ./qtmultimedia.nix {
-        inherit (pkgs.gst_all_1) gstreamer gst-plugins-base;
+        inherit (pkgs.gst_all_1)
+          gstreamer gst-plugins-base;
+        inherit (darwin.apple_sdk.frameworks)
+          OpenAL AVFoundation CoreMedia QuartzCore AppKit Quartz
+          AudioUnit AudioToolbox;
       };
       qtquickcontrols = callPackage ./qtquickcontrols.nix {};
+      qtquickcontrols2 = callPackage ./qtquickcontrols2.nix {};
       qtscript = callPackage ./qtscript {};
+      qtscxml = callPackage ./qtscxml.nix {};
       qtsensors = callPackage ./qtsensors.nix {};
+      qtserialbus = callPackage ./qtserialbus.nix {};
       qtserialport = callPackage ./qtserialport {};
       qtsvg = callPackage ./qtsvg.nix {};
       qttools = callPackage ./qttools {};
@@ -96,12 +110,14 @@ let
       qtxmlpatterns = callPackage ./qtxmlpatterns.nix {};
 
       env = callPackage ../qt-env.nix {};
-      full = env "qt-${qtbase.version}" [
+      full = with stdenv; env "qt-${qtbase.version}" ([
         qtconnectivity qtdeclarative qtdoc qtgraphicaleffects
-        qtimageformats qtlocation qtmultimedia qtquickcontrols qtscript
-        qtsensors qtserialport qtsvg qttools qttranslations qtwebsockets
-        qtx11extras qtxmlpatterns
-      ];
+        qtimageformats qtlocation qtmultimedia qtquickcontrols qtquickcontrols2
+        qtscript qtsensors qtscxml qtserialbus qtserialport qtsvg qttools qttranslations
+        qtwebsockets qtxmlpatterns
+      ]
+      ++ lib.optional isDarwin [ qtmacextras ]
+      ++ lib.optional isLinux [ qtx11extras ]);
 
       makeQtWrapper =
         makeSetupHook
diff --git a/pkgs/development/libraries/qt-5/5.7/qtbase/default.nix b/pkgs/development/libraries/qt-5/5.7/qtbase/default.nix
index f9d56612375c..28bd2b707c5a 100644
--- a/pkgs/development/libraries/qt-5/5.7/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-5/5.7/qtbase/default.nix
@@ -9,13 +9,16 @@
   libXcursor, libXext, libXi, libXrender, libinput, libjpeg, libpng, libtiff,
   libxcb, libxkbcommon, libxml2, libxslt, openssl, pcre16, sqlite, udev,
   xcbutil, xcbutilimage, xcbutilkeysyms, xcbutilrenderutil, xcbutilwm, xlibs,
-  zlib,
+  zlib, libmng, libwebp, jasper, double_conversion,
+
+  # OS X
+  Cocoa, CoreServices, CoreGraphics, CoreText, OpenGL, AppKit, Security,
+  SystemConfiguration, CFNetwork, DiskArbitration, IOKit,
 
   # optional dependencies
-  cups ? null, mysql ? null, postgresql ? null,
+  cups ? null, mysql ? null, postgresql ? null, mesa ? null,
 
   # options
-  mesaSupported, mesa,
   buildExamples ? false,
   buildTests ? false,
   developerBuild ? false,
@@ -36,12 +39,13 @@ stdenv.mkDerivation {
   patches =
     copyPathsToStore (lib.readPathsFromFile ./. ./series)
     ++ lib.optional decryptSslTraffic ./decrypt-ssl-traffic.patch
-    ++ lib.optional mesaSupported [ ./dlopen-gl.patch ./mkspecs-libgl.patch ];
+    ++ lib.optional (mesa != null) [ ./dlopen-gl.patch ./mkspecs-libgl.patch ];
 
   postPatch =
     ''
-      substituteInPlace configure --replace /bin/pwd pwd
-      substituteInPlace src/corelib/global/global.pri --replace /bin/ls ${coreutils}/bin/ls
+      sed -i "s|/bin/sh|/bin/bash|g" configure
+      sed -i 's|/bin/pwd|pwd|g' configure
+      sed -i "s|/bin/ls|${coreutils}/bin/ls|g" src/corelib/global/global.pri
       sed -e 's@/\(usr\|opt\)/@/var/empty/@g' -i config.tests/*/*.test -i mkspecs/*/*.conf
 
       sed -i 's/PATHS.*NO_DEFAULT_PATH//' "src/corelib/Qt5Config.cmake.in"
@@ -49,35 +53,25 @@ stdenv.mkDerivation {
       sed -i 's/NO_DEFAULT_PATH//' "src/gui/Qt5GuiConfigExtras.cmake.in"
       sed -i 's/PATHS.*NO_DEFAULT_PATH//' "mkspecs/features/data/cmake/Qt5BasicConfig.cmake.in"
 
-      substituteInPlace src/network/kernel/qdnslookup_unix.cpp \
-        --replace "@glibc@" "${stdenv.cc.libc.out}"
-      substituteInPlace src/network/kernel/qhostinfo_unix.cpp \
-        --replace "@glibc@" "${stdenv.cc.libc.out}"
+      sed -i "s|@glibc@|${stdenv.cc.libc.out}|g" src/network/kernel/qdnslookup_unix.cpp
+      sed -i "s|@glibc@|${stdenv.cc.libc.out}|g" src/network/kernel/qhostinfo_unix.cpp
 
-      substituteInPlace src/plugins/platforms/xcb/qxcbcursor.cpp \
-        --replace "@libXcursor@" "${libXcursor.out}"
+      sed -i "s|@libXcursor@|${libXcursor.out}|g" src/plugins/platforms/xcb/qxcbcursor.cpp
 
-      substituteInPlace src/network/ssl/qsslsocket_openssl_symbols.cpp \
-        --replace "@openssl@" "${openssl.out}"
+      sed -i "s|@openssl@|${openssl.out}|g" src/network/ssl/qsslsocket_openssl_symbols.cpp
 
-      substituteInPlace src/dbus/qdbus_symbols.cpp \
-        --replace "@dbus_libs@" "${dbus.lib}"
+      sed -i "s|@dbus_libs@|${dbus.lib}|g" src/dbus/qdbus_symbols.cpp
 
-      substituteInPlace \
-        src/plugins/platforminputcontexts/compose/generator/qtablegenerator.cpp \
-        --replace "@libX11@" "${libX11.out}"
+      sed -i "s|@libX11@|${libX11.out}|g" src/plugins/platforminputcontexts/compose/generator/qtablegenerator.cpp
     ''
-    + lib.optionalString mesaSupported ''
-      substituteInPlace \
-        src/plugins/platforms/xcb/gl_integrations/xcb_glx/qglxintegration.cpp \
-        --replace "@mesa_lib@" "${mesa.out}"
-      substituteInPlace mkspecs/common/linux.conf \
-        --replace "@mesa_lib@" "${mesa.out}" \
-        --replace "@mesa_inc@" "${mesa.dev or mesa}"
+    + lib.optionalString (mesa != null) ''
+      sed -i "s|@mesa_lib@|${mesa.out}|g" src/plugins/platforms/xcb/gl_integrations/xcb_glx/qglxintegration.cpp
+      sed -i "s|@mesa_lib@|${mesa.out}|g" mkspecs/common/linux.conf
+      sed -i "s|@mesa_inc@|${mesa.dev or mesa}|g" mkspecs/common/linux.conf
     '';
 
-
   setOutputFlags = false;
+
   preConfigure = ''
     export LD_LIBRARY_PATH="$PWD/lib:$PWD/plugins/platforms:$LD_LIBRARY_PATH"
     export MAKEFLAGS=-j$NIX_BUILD_CORES
@@ -92,41 +86,36 @@ stdenv.mkDerivation {
   prefixKey = "-prefix ";
 
   # -no-eglfs, -no-directfb, -no-linuxfb and -no-kms because of the current minimalist mesa
-  # TODO Remove obsolete and useless flags once the build will be totally mastered
-  configureFlags = ''
-    -verbose
-    -confirm-license
-    -opensource
 
+  /* Build with no ICU support on Darwin because of this:
+  https://wiki.qt.io/Locale_Support_in_Qt_5 */
+
+  # Configure flags in same order as used by `./configure --help`.
+
+  configureFlags = with stdenv; ''
     -release
-    -shared
     ${lib.optionalString developerBuild "-developer-build"}
+    -no-optimized-tools
+    -opensource
+    -confirm-license
+    -c++std c++11
+    -shared
     -largefile
     -accessibility
-    -rpath
-    -optimized-qmake
-    -strip
-    -no-reduce-relocations
-    -system-proxies
-    -pkg-config
 
-    -gui
-    -widgets
-    -opengl desktop
-    -qml-debug
-    -nis
-    -iconv
-    -icu
-    -pch
-    -glib
-    -xcb
-    -qpa xcb
-    -${lib.optionalString (cups == null) "no-"}cups
+    -no-sql-db2
+    -no-sql-ibase
+    ${lib.optionalString (null != mysql) "-plugin-sql-mysql"}
+    ${lib.optionalString (null == mysql) "-no-sql-mysql"}
+    -no-sql-oci
+    -no-sql-odbc
+    -no-sql-sqlite2
+    ${lib.optionalString (null != postgresql) "-plugin-sql-psql"}
+    ${lib.optionalString (null == postgresql) "-no-sql-psql"}
+    -no-sql-tds
 
-    -no-eglfs
-    -no-directfb
-    -no-linuxfb
-    -no-kms
+    -system-sqlite
+    -qml-debug
 
     ${lib.optionalString (!system-x86_64) "-no-sse2"}
     -no-sse3
@@ -135,30 +124,87 @@ stdenv.mkDerivation {
     -no-sse4.2
     -no-avx
     -no-avx2
+    -no-avx512
     -no-mips_dsp
     -no-mips_dspr2
 
+    -pkg-config
+
     -system-zlib
+    -no-mtdev
     -system-libpng
     -system-libjpeg
+    -system-doubleconversion
+    ${lib.optionalString isLinux "-system-freetype"}
+    ${lib.optionalString isDarwin "-no-freetype"}
     -system-harfbuzz
-    -system-xcb
-    -system-xkbcommon
+    ${lib.optionalString isLinux "-openssl-linked"}
+    ${lib.optionalString isDarwin "-no-openssl"}
+    -no-libproxy
     -system-pcre
-    -openssl-linked
-    -dbus-linked
-    -libinput
-    -gtk
-
-    -system-sqlite
-    -${if mysql != null then "plugin" else "no"}-sql-mysql
-    -${if postgresql != null then "plugin" else "no"}-sql-psql
+    -system-xcb
+    ${lib.optionalString isDarwin "-no-xkbcommon-x11"}
+    ${lib.optionalString isDarwin "-no-xkbcommon-evdev"}
+    -${lib.optionalString isDarwin "no-"}glib
+    ${lib.optionalString isDarwin "-no-pulseaudio"}
+    ${lib.optionalString isDarwin "-no-alsa"}
+    -${lib.optionalString isDarwin "no-"}gtk
 
     -make libs
     -make tools
     -${lib.optionalString (buildExamples == false) "no"}make examples
     -${lib.optionalString (buildTests == false) "no"}make tests
-    -v
+
+    -gui
+    -widgets
+    -${lib.optionalString isDarwin "no-"}rpath
+    -verbose
+    -nis
+    -${lib.optionalString (cups == null) "no-"}cups
+    -iconv
+    ${lib.optionalString isDarwin "-no-evdev"}
+    -no-tslib
+    -${lib.optionalString isDarwin "no-"}icu
+    -${lib.optionalString isDarwin "no-"}fontconfig
+    -strip
+    -pch
+    -no-ltcg
+    -dbus-linked
+    -no-reduce-relocations
+    ${lib.optionalString isDarwin "-no-use-gold-linker"}
+    -${lib.optionalString isDarwin "no-"}xcb
+    -no-eglfs
+    -no-kms
+    -no-gbm
+    -no-directfb
+    -no-linuxfb
+    -no-mirclient
+    -no-openvg
+    ${lib.optionalString isLinux "-qpa xcb"}
+    ${lib.optionalString isDarwin "-qpa cocoa"}
+    -opengl desktop
+    -${lib.optionalString isDarwin "no-"}libinput
+    -system-proxies
+
+    ${lib.optionalString isDarwin "-no-framework"}
+    ${lib.optionalString isDarwin "-securetransport"}
+    ${lib.optionalString isDarwin "-sdk macosx10.11"}
+
+    ${lib.optionalString isDarwin "-no-libudev"}
+'' +
+# TODO Figure out why autodetection fails on Darwin for the following libraries.
+lib.optionalString isDarwin ''
+    -I${zlib.out}/include/ -L${zlib.out}/lib
+    -I${libpng.dev}/include/ -L${libpng.out}/lib
+    -I${libjpeg.dev}/include/ -L${libjpeg.out}/lib
+    -I${double_conversion.out}/include/ -L${double_conversion.out}/lib
+    -I${harfbuzz.dev}/include/ -I${harfbuzz.out}/include/
+    -L${harfbuzz.out}/lib
+    -I${pcre16.dev}/include/ -L${pcre16.out}/lib
+    -I${libtiff.dev}/include/ -L${libtiff.out}/lib
+    -I${libmng.dev}/include/ -L${libmng.out}/lib
+    -I${libwebp.out}/include/ -L${libwebp.out}/lib
+    -I${jasper.dev}/include/ -L${jasper.out}/lib
   '';
 
   # PostgreSQL autodetection fails sporadically because Qt omits the "-lpq" flag
@@ -166,23 +212,33 @@ stdenv.mkDerivation {
   # To prevent these failures, we need to override PostgreSQL detection.
   PSQL_LIBS = lib.optionalString (postgresql != null) "-L${postgresql.lib}/lib -lpq";
 
-  propagatedBuildInputs = [
-    dbus glib libxml2 libxslt openssl pcre16 sqlite udev zlib
+  propagatedBuildInputs = with stdenv; [
+    dbus libxml2 libxslt pcre16 sqlite zlib double_conversion
 
     # Image formats
-    libjpeg libpng libtiff
+    libjpeg libpng libtiff libmng libwebp jasper
 
     # Text rendering
-    fontconfig freetype harfbuzz icu
+    harfbuzz
+  ]
+  ++ lib.optional isLinux [
+    glib openssl udev
+
+    # Text rendering
+    fontconfig freetype icu
 
     # X11 libs
     libX11 libXcomposite libXext libXi libXrender libxcb libxkbcommon xcbutil
     xcbutilimage xcbutilkeysyms xcbutilrenderutil xcbutilwm
   ]
-  ++ lib.optional mesaSupported mesa;
+  ++ lib.optional isDarwin [
+    Cocoa CoreServices CoreGraphics CoreText OpenGL AppKit
+    Security SystemConfiguration CFNetwork DiskArbitration IOKit
+  ]
+  ++ lib.optional (mesa != null) mesa;
 
-  buildInputs =
-    [ gtk3 libinput ]
+  buildInputs = with stdenv;
+    lib.optional isLinux [ gtk3 libinput ]
     ++ lib.optional developerBuild gdb
     ++ lib.optional (cups != null) cups
     ++ lib.optional (mysql != null) mysql.lib
@@ -241,7 +297,8 @@ stdenv.mkDerivation {
     description = "A cross-platform application framework for C++";
     license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
     maintainers = with maintainers; [ bbenoist qknight ttuegel ];
-    platforms = platforms.linux;
+    platforms = with platforms; linux ++ darwin;
+    hydraPlatforms = platforms.linux;
   };
 
 }
diff --git a/pkgs/development/libraries/qt-5/5.7/qtbase/xdg-config-dirs.patch b/pkgs/development/libraries/qt-5/5.7/qtbase/xdg-config-dirs.patch
index 1f2f316c5b26..07547c7d2d96 100644
--- a/pkgs/development/libraries/qt-5/5.7/qtbase/xdg-config-dirs.patch
+++ b/pkgs/development/libraries/qt-5/5.7/qtbase/xdg-config-dirs.patch
@@ -1,12 +1,12 @@
-Index: qtbase-opensource-src-5.7.0/src/corelib/io/qsettings.cpp
-===================================================================
---- qtbase-opensource-src-5.7.0.orig/src/corelib/io/qsettings.cpp
-+++ qtbase-opensource-src-5.7.0/src/corelib/io/qsettings.cpp
-@@ -1161,6 +1161,23 @@ QConfFileSettingsPrivate::QConfFileSetti
+diff --git a/src/corelib/io/qsettings.cpp b/src/corelib/io/qsettings.cpp
+index 6e788d2..fabb95f 100644
+--- a/src/corelib/io/qsettings.cpp
++++ b/src/corelib/io/qsettings.cpp
+@@ -1161,6 +1161,23 @@ QConfFileSettingsPrivate::QConfFileSettingsPrivate(QSettings::Format format,
          confFiles[F_System | F_Application].reset(QConfFile::fromName(systemPath + appFile, false));
      confFiles[F_System | F_Organization].reset(QConfFile::fromName(systemPath + orgFile, false));
  
-+#if !defined(Q_OS_WIN)
++#if defined(Q_OS_LINUX)
 +    // Add directories specified in $XDG_CONFIG_DIRS
 +    const QString pathEnv = QString::fromLocal8Bit(getenv("XDG_CONFIG_DIRS"));
 +    if (!pathEnv.isEmpty()) {
@@ -26,16 +26,19 @@ Index: qtbase-opensource-src-5.7.0/src/corelib/io/qsettings.cpp
      for (i = 0; i < NumConfFiles; ++i) {
          if (confFiles[i]) {
              spec = i;
-Index: qtbase-opensource-src-5.7.0/src/corelib/io/qsettings_p.h
-===================================================================
---- qtbase-opensource-src-5.7.0.orig/src/corelib/io/qsettings_p.h
-+++ qtbase-opensource-src-5.7.0/src/corelib/io/qsettings_p.h
-@@ -246,7 +246,7 @@ public:
+diff --git a/src/corelib/io/qsettings_p.h b/src/corelib/io/qsettings_p.h
+index 9d7b667..b6e6433 100644
+--- a/src/corelib/io/qsettings_p.h
++++ b/src/corelib/io/qsettings_p.h
+@@ -246,7 +246,11 @@ public:
          F_Organization = 0x1,
          F_User = 0x0,
          F_System = 0x2,
--        NumConfFiles = 4
++#if defined(Q_OS_LINUX)
 +        NumConfFiles = 40 // HACK: increase NumConfFiles from 4 to 40 in order to accommodate more paths in $XDG_CONFIG_DIRS -- ellis
++#else
+         NumConfFiles = 4
++#endif
      };
  
      QSettings::Format format;
diff --git a/pkgs/development/libraries/qt-5/5.7/qtconnectivity.nix b/pkgs/development/libraries/qt-5/5.7/qtconnectivity.nix
index 95cd6fea79b4..252988259f61 100644
--- a/pkgs/development/libraries/qt-5/5.7/qtconnectivity.nix
+++ b/pkgs/development/libraries/qt-5/5.7/qtconnectivity.nix
@@ -1,6 +1,7 @@
-{ qtSubmodule, qtbase, qtdeclarative }:
+{ qtSubmodule, qtbase, qtdeclarative, bluez, stdenv, pkgconfig }:
 
 qtSubmodule {
   name = "qtconnectivity";
   qtInputs = [ qtbase qtdeclarative ];
+  buildInputs = with stdenv; lib.optional isLinux [ bluez pkgconfig ];
 }
diff --git a/pkgs/development/libraries/qt-5/5.7/qtmacextras.nix b/pkgs/development/libraries/qt-5/5.7/qtmacextras.nix
new file mode 100644
index 000000000000..fae8065dc7e1
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.7/qtmacextras.nix
@@ -0,0 +1,6 @@
+{ qtSubmodule, qtbase }:
+
+qtSubmodule {
+  name = "qtmacextras";
+  qtInputs = [ qtbase ];
+}
diff --git a/pkgs/development/libraries/qt-5/5.7/qtmultimedia.nix b/pkgs/development/libraries/qt-5/5.7/qtmultimedia.nix
index 7c1cc5da07e3..466a19a292a4 100644
--- a/pkgs/development/libraries/qt-5/5.7/qtmultimedia.nix
+++ b/pkgs/development/libraries/qt-5/5.7/qtmultimedia.nix
@@ -1,12 +1,15 @@
-{ qtSubmodule, qtbase, qtdeclarative, pkgconfig
-, alsaLib, gstreamer, gst-plugins-base, libpulseaudio
+{ qtSubmodule, qtbase, qtdeclarative, pkgconfig, stdenv,
+  alsaLib, gstreamer, gst-plugins-base, libpulseaudio, openal,
+  OpenAL, AVFoundation, CoreMedia, QuartzCore, AppKit, Quartz,
+  AudioUnit, AudioToolbox
 }:
 
 qtSubmodule {
   name = "qtmultimedia";
   qtInputs = [ qtbase qtdeclarative ];
-  buildInputs = [
-    pkgconfig alsaLib gstreamer gst-plugins-base libpulseaudio
-  ];
+  buildInputs = with stdenv; [ pkgconfig gstreamer gst-plugins-base ]
+  ++ lib.optional isLinux [ alsaLib libpulseaudio openal ]
+  ++ lib.optional isDarwin [ OpenAL AVFoundation CoreMedia QuartzCore AppKit Quartz
+    AudioUnit AudioToolbox ];
   qmakeFlags = [ "GST_VERSION=1.0" ];
 }
diff --git a/pkgs/development/libraries/qt-5/5.7/qtquickcontrols2.nix b/pkgs/development/libraries/qt-5/5.7/qtquickcontrols2.nix
new file mode 100644
index 000000000000..19750f2fd99d
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.7/qtquickcontrols2.nix
@@ -0,0 +1,6 @@
+{ qtSubmodule, qtdeclarative }:
+
+qtSubmodule {
+  name = "qtquickcontrols2";
+  qtInputs = [ qtdeclarative ];
+}
diff --git a/pkgs/development/libraries/qt-5/5.7/qtscxml.nix b/pkgs/development/libraries/qt-5/5.7/qtscxml.nix
new file mode 100644
index 000000000000..eb177b1f5bc1
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.7/qtscxml.nix
@@ -0,0 +1,6 @@
+{ qtSubmodule, qtbase, qtdeclarative }:
+
+qtSubmodule {
+  name = "qtscxml";
+  qtInputs = [ qtbase qtdeclarative ];
+}
diff --git a/pkgs/development/libraries/qt-5/5.7/qtserialbus.nix b/pkgs/development/libraries/qt-5/5.7/qtserialbus.nix
new file mode 100644
index 000000000000..779e2a3bd5c3
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.7/qtserialbus.nix
@@ -0,0 +1,6 @@
+{ qtSubmodule, qtbase, qtserialport }:
+
+qtSubmodule {
+  name = "qtserialbus";
+  qtInputs = [ qtbase qtserialport ];
+}
diff --git a/pkgs/development/libraries/qt-5/5.7/qtserialport/default.nix b/pkgs/development/libraries/qt-5/5.7/qtserialport/default.nix
index 32549c95344a..a9ca6f258f76 100644
--- a/pkgs/development/libraries/qt-5/5.7/qtserialport/default.nix
+++ b/pkgs/development/libraries/qt-5/5.7/qtserialport/default.nix
@@ -1,12 +1,12 @@
-{ qtSubmodule, qtbase, substituteAll, libudev }:
+{ qtSubmodule, qtbase, substituteAll, libudev, stdenv }:
 
 qtSubmodule {
   name = "qtserialport";
   qtInputs = [ qtbase ];
-  patches = [
+  patches = if stdenv.isLinux then [
     (substituteAll {
       src = ./0001-dlopen-serialport-udev.patch;
       libudev = libudev.out;
     })
-  ];
+  ] else [];
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2666b2c3cb08..f0e177a7c015 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9160,7 +9160,11 @@ in
     in recurseIntoAttrs (imported.override (super: qt5LibsFun));
 
   qt57 =
-    let imported = import ../development/libraries/qt-5/5.7 { inherit pkgs; };
+    let imported = import ../development/libraries/qt-5/5.7 {
+        inherit pkgs;
+        inherit darwin;
+        inherit fixDarwinDylibNames;
+    };
     in recurseIntoAttrs (imported.override (super: qt5LibsFun));
 
   qt5 = self.qt56;
