From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/31] Make picard work perfectly with new wrapping method
Date: Sun, 12 Apr 2020 20:51:06 +0000
Message-ID: <85103.patch.6283f15bb9b6@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/6283f15bb9b65af64571a78b039115807dcc2958
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/picard/default.nix    | 17 +++++++-------
 pkgs/build-support/neowrap.nix                | 22 +++++++++----------
 .../libraries/gstreamer/bad/default.nix       |  6 +++++
 .../libraries/gstreamer/base/default.nix      |  3 +++
 .../libraries/gstreamer/core/default.nix      |  6 +++++
 .../libraries/gstreamer/ges/default.nix       |  6 +++++
 .../libraries/gstreamer/good/default.nix      |  6 +++++
 .../libraries/gstreamer/libav/default.nix     |  6 +++++
 .../libraries/gstreamer/ugly/default.nix      |  6 +++++
 .../libraries/gstreamer/vaapi/default.nix     |  6 +++++
 .../libraries/qt-5/modules/qtbase.nix         |  2 +-
 .../libraries/qt-5/modules/qtcharts.nix       |  2 +-
 .../libraries/qt-5/modules/qtdeclarative.nix  |  2 +-
 .../libraries/qt-5/modules/qtmultimedia.nix   |  2 +-
 .../qt-5/modules/qtquickcontrols2.nix         |  2 +-
 .../libraries/qt-5/modules/qtsvg.nix          |  2 +-
 .../libraries/qt-5/modules/qtwayland.nix      |  2 +-
 pkgs/top-level/all-packages.nix               | 11 +++++++++-
 18 files changed, 82 insertions(+), 27 deletions(-)

diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
index 5830e1eefb88..8a5c947d3d39 100644
--- a/pkgs/applications/audio/picard/default.nix
+++ b/pkgs/applications/audio/picard/default.nix
@@ -21,7 +21,15 @@ in pythonPackages.buildPythonApplication rec {
     sha256 = "0xalg4dvaqb396h4s6gzxnplgv1lcvsczmmrlhyrj0kfj10amhsj";
   };
 
-  nativeBuildInputs = [ gettext qt5.wrapQtAppsHook qt5.qtbase ]
+  nativeBuildInputs = [ gettext qt5.wrapQtAppsHook ];
+
+  propagatedBuildInputs = with pythonPackages; [
+    qt5.qtbase
+    pyqt5
+    mutagen
+    chromaprint
+    discid
+  ]
     ++ stdenv.lib.optionals (pyqt5.multimediaEnabled) [
       qt5.qtmultimedia.bin
       gst_all_1.gstreamer
@@ -32,13 +40,6 @@ in pythonPackages.buildPythonApplication rec {
     ]
   ;
 
-  propagatedBuildInputs = with pythonPackages; [
-    pyqt5
-    mutagen
-    chromaprint
-    discid
-  ];
-
   prePatch = ''
     # Pesky unicode punctuation.
     substituteInPlace setup.cfg --replace "‘" "'"
diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index 9acb17483bb9..7b01ab2d1196 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -36,18 +36,18 @@ let
       map (
         pkg:
         if (builtins.typeOf pkg) == "set" then
-          if builtins.hasAttr "buildInputs" pkg then
-            # builtins.trace "pkg is of type ${(builtins.typeOf pkg)} and it's ${(builtins.toJSON pkg)}" (getAllInputs pkg.buildInputs pkgsFound ++ [ pkg ])
-            (getAllInputs pkg.buildInputs pkgsFound ++ [ pkg ])
+          if builtins.hasAttr "buildInputs" pkg || builtins.hasAttr "propagatedBuildInputs" pkg then
+            # builtins.trace "pkg is of type ${builtins.typeOf pkg} and it's ${builtins.toJSON pkg}, with inputs: ${builtins.toJSON (pkg.buildInputs ++ pkg.propagatedBuildInputs)}" (getAllInputs (pkg.buildInputs ++ pkg.propagatedBuildInputs) (pkgsFound ++ [ pkg ]))
+            (getAllInputs (pkg.buildInputs ++ pkg.propagatedBuildInputs) (pkgsFound ++ [ pkg ]))
           else
             pkgsFound ++ [ pkg ]
         else
-          # builtins.trace "pkg is not a set but a ${(builtins.typeOf pkg)} at ${(builtins.toJSON pkg)}, current pkgsFound is ${(builtins.toJSON pkgsFound)}" pkgsFound
+          # builtins.trace "pkg is not a set but a ${builtins.typeOf pkg} at ${builtins.toJSON pkg}, current pkgsFound is ${builtins.toJSON pkgsFound}" pkgsFound
           pkgsFound
       ) pkgs;
-    # allInputs = builtins.trace "allinputs is ${builtins.toJSON (getAllInputs pkgList [])}" (getAllInputs pkgList []);
     allPkgs = (lib.lists.flatten pkgList) ++ extraPkgsByOverride ++ extraPkgs;
-    allInputs = lib.lists.flatten (getAllInputs allPkgs []);
+    allInputs = lib.lists.unique (lib.lists.flatten (getAllInputs allPkgs []));
+    allInputs_ = builtins.trace "${builtins.toJSON allInputs}" allInputs;
     # filter out of all the inputs the packages with the propagateEnv attribute
     envPkgs = builtins.filter (
       pkg:
@@ -89,9 +89,9 @@ let
         }
       ) pkg.propagateEnv)
     ) envPkgs;
-    # envInfo_ = builtins.trace "envInfo is ${(builtins.toJSON envInfo)}" envInfo;
+    envInfo_ = builtins.trace "envInfo is ${(builtins.toJSON envInfo)}" envInfo;
     envInfoFolded = lib.attrsets.foldAttrs (n: a: [n] ++ a) [] envInfo;
-    # envInfoFolded_ = builtins.trace "envInfoFolded is ${(builtins.toJSON envInfoFolded)}" envInfoFolded;
+    envInfoFolded_ = builtins.trace "envInfoFolded is ${(builtins.toJSON envInfoFolded)}" envInfoFolded;
     # Where we add stuff according to encyclopedia.wrapOut
     envInfoWithLocal = lib.attrsets.mapAttrs (
       name:
@@ -101,7 +101,7 @@ let
       else
         values
     ) envInfoFolded;
-    # envInfoWithLocal_ = builtins.trace "envInfoWithLocal is ${(builtins.toJSON envInfoWithLocal)}" envInfoWithLocal;
+    envInfoWithLocal_ = builtins.trace "envInfoWithLocal is ${(builtins.toJSON envInfoWithLocal)}" envInfoWithLocal;
     makeWrapperArgs = lib.attrsets.mapAttrsToList (
       key:
       value:
@@ -112,7 +112,7 @@ let
         "--prefix ${key} ${sep} ${builtins.concatStringsSep sep value}"
       )
     ) envInfoWithLocal;
-    # makeWrapperArgs_ = builtins.trace "makeWrapperArgs is ${(builtins.toJSON makeWrapperArgs)}" makeWrapperArgs;
+    makeWrapperArgs_ = builtins.trace "makeWrapperArgs is ${(builtins.toJSON makeWrapperArgs)}" makeWrapperArgs;
   in
   symlinkJoin {
     name = "runtime-env";
@@ -121,7 +121,7 @@ let
     buildInputs = [ makeWrapper ];
     postBuild = ''
       for i in $out/bin/*; do
-        wrapProgram "$i" ${(builtins.concatStringsSep " " makeWrapperArgs)}
+        wrapProgram "$i" ${(builtins.concatStringsSep " " makeWrapperArgs_)}
       done
     '';
   };
diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index ae5fd7531325..b854d9798310 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -278,6 +278,12 @@ in stdenv.mkDerivation rec {
   # that trip up clang with format security enabled.
   hardeningDisable = [ "format" ];
 
+  passthru = {
+    propagateEnv = {
+      GST_PLUGIN_SYSTEM_PATH_1_0 = "%out%/lib/gstreamer-1.0";
+    };
+  };
+
   doCheck = false; # fails 20 out of 58 tests, expensive
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
index 79405e5077e0..c31883aa855f 100644
--- a/pkgs/development/libraries/gstreamer/base/default.nix
+++ b/pkgs/development/libraries/gstreamer/base/default.nix
@@ -135,6 +135,9 @@ stdenv.mkDerivation rec {
   doCheck = false; # fails, wants DRI access for OpenGL
 
   passthru = {
+    propagateEnv = {
+      GST_PLUGIN_SYSTEM_PATH_1_0 = "%out%/lib/gstreamer-1.0";
+    };
     # Downstream `gst-*` packages depending on `gst-plugins-base`
     # have meson build options like 'gl' etc. that depend
     # on these features being built in `-base`.
diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
index 67a0aa9f3f89..6ded813d642c 100644
--- a/pkgs/development/libraries/gstreamer/core/default.nix
+++ b/pkgs/development/libraries/gstreamer/core/default.nix
@@ -100,6 +100,12 @@ stdenv.mkDerivation rec {
     moveToOutput "share/bash-completion" "$dev"
   '';
 
+  passthru = {
+    propagateEnv = {
+      GST_PLUGIN_SYSTEM_PATH_1_0 = "%out%/lib/gstreamer-1.0";
+    };
+  };
+
   setupHook = ./setup-hook.sh;
 
   meta = with lib ;{
diff --git a/pkgs/development/libraries/gstreamer/ges/default.nix b/pkgs/development/libraries/gstreamer/ges/default.nix
index af2579d0594b..aabbe73a670f 100644
--- a/pkgs/development/libraries/gstreamer/ges/default.nix
+++ b/pkgs/development/libraries/gstreamer/ges/default.nix
@@ -55,6 +55,12 @@ stdenv.mkDerivation rec {
     sed -i -r -e 's/p(bad|good) = .*/p\1 = pbase/' tests/check/meson.build
   '';
 
+  passthru = {
+    propagateEnv = {
+      GST_PLUGIN_SYSTEM_PATH_1_0 = "%out%/lib/gstreamer-1.0";
+    };
+  };
+
   meta = with stdenv.lib; {
     description = "Library for creation of audio/video non-linear editors";
     homepage = "https://gstreamer.freedesktop.org";
diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index a7c2bcf838e7..8df1a2a20553 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -136,6 +136,12 @@ stdenv.mkDerivation rec {
   # fails 1 tests with "Unexpected critical/warning: g_object_set_is_valid_property: object class 'GstRtpStorage' has no property named ''"
   doCheck = false;
 
+  passthru = {
+    propagateEnv = {
+      GST_PLUGIN_SYSTEM_PATH_1_0 = "%out%/lib/gstreamer-1.0";
+    };
+  };
+
   meta = with stdenv.lib; {
     description = "GStreamer Good Plugins";
     homepage = "https://gstreamer.freedesktop.org";
diff --git a/pkgs/development/libraries/gstreamer/libav/default.nix b/pkgs/development/libraries/gstreamer/libav/default.nix
index e36eba370071..57816076c248 100644
--- a/pkgs/development/libraries/gstreamer/libav/default.nix
+++ b/pkgs/development/libraries/gstreamer/libav/default.nix
@@ -37,6 +37,12 @@ stdenv.mkDerivation rec {
     libav
   ];
 
+  passthru = {
+    propagateEnv = {
+      GST_PLUGIN_SYSTEM_PATH_1_0 = "%out%/lib/gstreamer-1.0";
+    };
+  };
+
   meta = with lib; {
     description = "FFmpeg/libav plugin for GStreamer";
     homepage = "https://gstreamer.freedesktop.org";
diff --git a/pkgs/development/libraries/gstreamer/ugly/default.nix b/pkgs/development/libraries/gstreamer/ugly/default.nix
index d8c36fa40705..3edc3a4401e5 100644
--- a/pkgs/development/libraries/gstreamer/ugly/default.nix
+++ b/pkgs/development/libraries/gstreamer/ugly/default.nix
@@ -55,6 +55,12 @@ stdenv.mkDerivation rec {
     DiskArbitration
   ]);
 
+  passthru = {
+    propagateEnv = {
+      GST_PLUGIN_SYSTEM_PATH_1_0 = "%out%/lib/gstreamer-1.0";
+    };
+  };
+
   mesonFlags = [
     "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
     "-Dsidplay=disabled" # sidplay / sidplay/player.h isn't packaged in nixpkgs as of writing
diff --git a/pkgs/development/libraries/gstreamer/vaapi/default.nix b/pkgs/development/libraries/gstreamer/vaapi/default.nix
index cac56f64cc91..a02c997a8876 100644
--- a/pkgs/development/libraries/gstreamer/vaapi/default.nix
+++ b/pkgs/development/libraries/gstreamer/vaapi/default.nix
@@ -62,6 +62,12 @@ stdenv.mkDerivation rec {
     "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
   ];
 
+  passthru = {
+    propagateEnv = {
+      GST_PLUGIN_SYSTEM_PATH_1_0 = "%out%/lib/gstreamer-1.0";
+    };
+  };
+
   meta = with stdenv.lib; {
     description = "Set of VAAPI GStreamer Plug-ins";
     homepage = "https://gstreamer.freedesktop.org";
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index f629492507e5..70e8e8a11ec0 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -164,7 +164,7 @@ stdenv.mkDerivation rec {
   passthru = {
     propagateEnv = {
       QT_PLUGIN_PATH = "%bin%/${qtPluginPrefix}";
-      # QML2_PLUGIN_PATH = "%bin%/${qtQmlPrefix}";
+      # QML2_IMPORT_PATH = "%bin%/${qtQmlPrefix}";
     };
   };
 
diff --git a/pkgs/development/libraries/qt-5/modules/qtcharts.nix b/pkgs/development/libraries/qt-5/modules/qtcharts.nix
index c0f46cebcc30..ba6a45c4e5ef 100644
--- a/pkgs/development/libraries/qt-5/modules/qtcharts.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtcharts.nix
@@ -7,7 +7,7 @@ qtModule {
   passthru = {
     propagateEnv = {
       QT_PLUGIN_PATH = "%bin%/${qtbase.qtPluginPrefix}";
-      QML2_PLUGIN_PATH = "%bin%/${qtbase.qtQmlPrefix}";
+      QML2_IMPORT_PATH = "%bin%/${qtbase.qtQmlPrefix}";
     };
   };
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix
index 85ebd61c302b..feedbb619c12 100644
--- a/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix
@@ -26,7 +26,7 @@ qtModule {
   passthru = {
     propagateEnv = {
       QT_PLUGIN_PATH = "%bin%/${qtbase.qtPluginPrefix}";
-      QML2_PLUGIN_PATH = "%bin%/${qtbase.qtQmlPrefix}";
+      QML2_IMPORT_PATH = "%bin%/${qtbase.qtQmlPrefix}";
     };
   };
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
index bfb303f44b42..6988483f4dcc 100644
--- a/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
@@ -16,7 +16,7 @@ qtModule {
   passthru = {
     propagateEnv = {
       QT_PLUGIN_PATH = "%bin%/${qtbase.qtPluginPrefix}";
-      QML2_PLUGIN_PATH = "%bin%/${qtbase.qtQmlPrefix}";
+      QML2_IMPORT_PATH = "%bin%/${qtbase.qtQmlPrefix}";
     };
   };
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtquickcontrols2.nix b/pkgs/development/libraries/qt-5/modules/qtquickcontrols2.nix
index 5d2fa086f9ca..0b72685339e4 100644
--- a/pkgs/development/libraries/qt-5/modules/qtquickcontrols2.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtquickcontrols2.nix
@@ -7,7 +7,7 @@ qtModule {
   passthru = {
     propagateEnv = {
       # QT_PLUGIN_PATH = "%bin%/${qtbase.qtPluginPrefix}";
-      QML2_PLUGIN_PATH = "%bin%/${qtbase.qtQmlPrefix}";
+      QML2_IMPORT_PATH = "%bin%/${qtbase.qtQmlPrefix}";
     };
   };
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtsvg.nix b/pkgs/development/libraries/qt-5/modules/qtsvg.nix
index 7ec1189acab0..3786845c298f 100644
--- a/pkgs/development/libraries/qt-5/modules/qtsvg.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtsvg.nix
@@ -7,7 +7,7 @@ qtModule {
   passthru = {
     propagateEnv = {
       QT_PLUGIN_PATH = "%bin%/${qtbase.qtPluginPrefix}";
-      # QML2_PLUGIN_PATH = "%bin%/${qtbase.qtQmlPrefix}";
+      # QML2_IMPORT_PATH = "%bin%/${qtbase.qtQmlPrefix}";
     };
   };
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtwayland.nix b/pkgs/development/libraries/qt-5/modules/qtwayland.nix
index c12b04dd9dc8..1d191b031bd4 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwayland.nix
@@ -9,7 +9,7 @@ qtModule {
   passthru = {
     propagateEnv = {
       QT_PLUGIN_PATH = "%bin%/${qtbase.qtPluginPrefix}";
-      QML2_PLUGIN_PATH = "%bin%/${qtbase.qtQmlPrefix}";
+      QML2_IMPORT_PATH = "%bin%/${qtbase.qtQmlPrefix}";
     };
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91e835a1f593..679e35ee9962 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19751,7 +19751,7 @@ in
 
   gvisor-containerd-shim = callPackage ../applications/virtualization/gvisor/containerd-shim.nix { };
 
-  guvcview = callPackage ../os-specific/linux/guvcview { };
+  guvcview = wrapGApps (callPackage ../os-specific/linux/guvcview { }) {  };
 
   gxmessage = callPackage ../applications/misc/gxmessage { };
 
@@ -21196,6 +21196,15 @@ in
 
   picard = callPackage ../applications/audio/picard { };
 
+  picard-newly-unwrapped = (picard.override {
+    qt5 = qt5 // {
+      wrapQtAppsHook = null;
+    };
+  }).overrideAttrs(oldAttrs: {
+    preFixup = "";
+  });
+  picard-newly-wrapped = wrapGeneric picard-newly-unwrapped {};
+
   picocom = callPackage ../tools/misc/picocom {
     inherit (darwin.apple_sdk.frameworks) IOKit;
   };
