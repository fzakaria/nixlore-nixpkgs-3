From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/31] use @out@ and not %out%
Date: Sun, 12 Apr 2020 20:51:10 +0000
Message-ID: <85103.patch.f173b808ed9e@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/f173b808ed9e68f252dbbc78d409a7a7fb5f36de
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/neowrap.nix                                | 2 +-
 pkgs/development/libraries/atk/default.nix                    | 2 +-
 pkgs/development/libraries/dconf/default.nix                  | 2 +-
 pkgs/development/libraries/gdk-pixbuf/default.nix             | 2 +-
 pkgs/development/libraries/gobject-introspection/default.nix  | 2 +-
 .../libraries/gsettings-desktop-schemas/default.nix           | 4 ++--
 pkgs/development/libraries/gstreamer/bad/default.nix          | 2 +-
 pkgs/development/libraries/gstreamer/base/default.nix         | 2 +-
 pkgs/development/libraries/gstreamer/core/default.nix         | 2 +-
 pkgs/development/libraries/gstreamer/ges/default.nix          | 2 +-
 pkgs/development/libraries/gstreamer/good/default.nix         | 2 +-
 pkgs/development/libraries/gstreamer/libav/default.nix        | 2 +-
 pkgs/development/libraries/gstreamer/ugly/default.nix         | 2 +-
 pkgs/development/libraries/gstreamer/vaapi/default.nix        | 2 +-
 pkgs/development/libraries/gtk/3.x.nix                        | 4 ++--
 pkgs/development/libraries/gvfs/default.nix                   | 2 +-
 pkgs/development/libraries/librsvg/default.nix                | 4 ++--
 pkgs/development/libraries/pango/default.nix                  | 2 +-
 pkgs/development/libraries/qt-5/modules/qtbase.nix            | 4 ++--
 pkgs/development/libraries/qt-5/modules/qtcharts.nix          | 4 ++--
 pkgs/development/libraries/qt-5/modules/qtdeclarative.nix     | 4 ++--
 pkgs/development/libraries/qt-5/modules/qtmultimedia.nix      | 4 ++--
 pkgs/development/libraries/qt-5/modules/qtquickcontrols2.nix  | 4 ++--
 pkgs/development/libraries/qt-5/modules/qtsvg.nix             | 4 ++--
 pkgs/development/libraries/qt-5/modules/qtwayland.nix         | 4 ++--
 25 files changed, 35 insertions(+), 35 deletions(-)

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index 96efd1527142..2c78a6878c87 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -72,7 +72,7 @@ let
           inherit pkg;
           outputs = lib.lists.subtractLists [outname] outputs;
           envStr = builtins.replaceStrings
-            [ "%${outname}%" ]
+            [ "@${outname}@" ]
             [ "${pkg.${outname}}" ]
           envStr;
         }
diff --git a/pkgs/development/libraries/atk/default.nix b/pkgs/development/libraries/atk/default.nix
index a7e7fda2b558..bbbd4f6a8cc3 100644
--- a/pkgs/development/libraries/atk/default.nix
+++ b/pkgs/development/libraries/atk/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
       packageName = pname;
     };
     propagateEnv = {
-      GI_TYPELIB_PATH = "%out%/lib/girepository-1.0";
+      GI_TYPELIB_PATH = "@out@/lib/girepository-1.0";
     };
   };
 
diff --git a/pkgs/development/libraries/dconf/default.nix b/pkgs/development/libraries/dconf/default.nix
index 6698ba0773cf..9f4926fa4139 100644
--- a/pkgs/development/libraries/dconf/default.nix
+++ b/pkgs/development/libraries/dconf/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
       packageName = pname;
     };
     propagateEnv = {
-      GIO_EXTRA_MODULES = "%lib%/lib/gio/modules";
+      GIO_EXTRA_MODULES = "@lib@/lib/gio/modules";
     };
   };
 
diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
index f69739296295..3d297fc9d505 100644
--- a/pkgs/development/libraries/gdk-pixbuf/default.nix
+++ b/pkgs/development/libraries/gdk-pixbuf/default.nix
@@ -100,7 +100,7 @@ in stdenv.mkDerivation rec {
     moduleDir = "lib/gdk-pixbuf-2.0/2.10.0/loaders";
     cacheFile = "lib/gdk-pixbuf-2.0/2.10.0/loaders.cache";
     propagateEnv = {
-      GI_TYPELIB_PATH = "%out%/lib/girepository-1.0";
+      GI_TYPELIB_PATH = "@out@/lib/girepository-1.0";
     };
   };
 
diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
index aec0ce92a78d..8156e1a765bd 100644
--- a/pkgs/development/libraries/gobject-introspection/default.nix
+++ b/pkgs/development/libraries/gobject-introspection/default.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
       packageName = pname;
     };
     propagateEnv = {
-      GI_TYPELIB_PATH = "%out%/lib/girepository-1.0";
+      GI_TYPELIB_PATH = "@out@/lib/girepository-1.0";
     };
   };
 
diff --git a/pkgs/development/libraries/gsettings-desktop-schemas/default.nix b/pkgs/development/libraries/gsettings-desktop-schemas/default.nix
index 661ef54c0e40..b6aee0f4c103 100644
--- a/pkgs/development/libraries/gsettings-desktop-schemas/default.nix
+++ b/pkgs/development/libraries/gsettings-desktop-schemas/default.nix
@@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
   passthru = {
     updateScript = gnome3.updateScript { packageName = "gsettings-desktop-schemas"; };
     propagateEnv = {
-      XDG_DATA_DIRS = "%out%/share/gsettings-schemas/${pname}-${version}";
-      GI_TYPELIB_PATH = "%out%/lib/girepository-1.0";
+      XDG_DATA_DIRS = "@out@/share/gsettings-schemas/${pname}-${version}";
+      GI_TYPELIB_PATH = "@out@/lib/girepository-1.0";
     };
   };
 
diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index b854d9798310..a43ec17c2b8c 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -280,7 +280,7 @@ in stdenv.mkDerivation rec {
 
   passthru = {
     propagateEnv = {
-      GST_PLUGIN_SYSTEM_PATH_1_0 = "%out%/lib/gstreamer-1.0";
+      GST_PLUGIN_SYSTEM_PATH_1_0 = "@out@/lib/gstreamer-1.0";
     };
   };
 
diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
index c31883aa855f..02cbe7326f3d 100644
--- a/pkgs/development/libraries/gstreamer/base/default.nix
+++ b/pkgs/development/libraries/gstreamer/base/default.nix
@@ -136,7 +136,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     propagateEnv = {
-      GST_PLUGIN_SYSTEM_PATH_1_0 = "%out%/lib/gstreamer-1.0";
+      GST_PLUGIN_SYSTEM_PATH_1_0 = "@out@/lib/gstreamer-1.0";
     };
     # Downstream `gst-*` packages depending on `gst-plugins-base`
     # have meson build options like 'gl' etc. that depend
diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
index 6ded813d642c..b49f0f8e5956 100644
--- a/pkgs/development/libraries/gstreamer/core/default.nix
+++ b/pkgs/development/libraries/gstreamer/core/default.nix
@@ -102,7 +102,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     propagateEnv = {
-      GST_PLUGIN_SYSTEM_PATH_1_0 = "%out%/lib/gstreamer-1.0";
+      GST_PLUGIN_SYSTEM_PATH_1_0 = "@out@/lib/gstreamer-1.0";
     };
   };
 
diff --git a/pkgs/development/libraries/gstreamer/ges/default.nix b/pkgs/development/libraries/gstreamer/ges/default.nix
index aabbe73a670f..2c2c7495c50c 100644
--- a/pkgs/development/libraries/gstreamer/ges/default.nix
+++ b/pkgs/development/libraries/gstreamer/ges/default.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     propagateEnv = {
-      GST_PLUGIN_SYSTEM_PATH_1_0 = "%out%/lib/gstreamer-1.0";
+      GST_PLUGIN_SYSTEM_PATH_1_0 = "@out@/lib/gstreamer-1.0";
     };
   };
 
diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index 8df1a2a20553..8ef2abf21156 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -138,7 +138,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     propagateEnv = {
-      GST_PLUGIN_SYSTEM_PATH_1_0 = "%out%/lib/gstreamer-1.0";
+      GST_PLUGIN_SYSTEM_PATH_1_0 = "@out@/lib/gstreamer-1.0";
     };
   };
 
diff --git a/pkgs/development/libraries/gstreamer/libav/default.nix b/pkgs/development/libraries/gstreamer/libav/default.nix
index 57816076c248..b800ac6c321a 100644
--- a/pkgs/development/libraries/gstreamer/libav/default.nix
+++ b/pkgs/development/libraries/gstreamer/libav/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     propagateEnv = {
-      GST_PLUGIN_SYSTEM_PATH_1_0 = "%out%/lib/gstreamer-1.0";
+      GST_PLUGIN_SYSTEM_PATH_1_0 = "@out@/lib/gstreamer-1.0";
     };
   };
 
diff --git a/pkgs/development/libraries/gstreamer/ugly/default.nix b/pkgs/development/libraries/gstreamer/ugly/default.nix
index 3edc3a4401e5..2c4ab2615c32 100644
--- a/pkgs/development/libraries/gstreamer/ugly/default.nix
+++ b/pkgs/development/libraries/gstreamer/ugly/default.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     propagateEnv = {
-      GST_PLUGIN_SYSTEM_PATH_1_0 = "%out%/lib/gstreamer-1.0";
+      GST_PLUGIN_SYSTEM_PATH_1_0 = "@out@/lib/gstreamer-1.0";
     };
   };
 
diff --git a/pkgs/development/libraries/gstreamer/vaapi/default.nix b/pkgs/development/libraries/gstreamer/vaapi/default.nix
index a02c997a8876..2095378654d8 100644
--- a/pkgs/development/libraries/gstreamer/vaapi/default.nix
+++ b/pkgs/development/libraries/gstreamer/vaapi/default.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     propagateEnv = {
-      GST_PLUGIN_SYSTEM_PATH_1_0 = "%out%/lib/gstreamer-1.0";
+      GST_PLUGIN_SYSTEM_PATH_1_0 = "@out@/lib/gstreamer-1.0";
     };
   };
 
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index ca08d1334d16..0ca84923f5e1 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -190,8 +190,8 @@ stdenv.mkDerivation rec {
       attrPath = "gtk3";
     };
     propagateEnv = {
-      XDG_DATA_DIRS = "%out%/share/gsettings-schemas/${pname}-${version}";
-      GI_TYPELIB_PATH = "%out%/lib/girepository-1.0";
+      XDG_DATA_DIRS = "@out@/share/gsettings-schemas/${pname}-${version}";
+      GI_TYPELIB_PATH = "@out@/lib/girepository-1.0";
     };
   };
 
diff --git a/pkgs/development/libraries/gvfs/default.nix b/pkgs/development/libraries/gvfs/default.nix
index b3e01d4d03fa..9904e40550ab 100644
--- a/pkgs/development/libraries/gvfs/default.nix
+++ b/pkgs/development/libraries/gvfs/default.nix
@@ -121,7 +121,7 @@ stdenv.mkDerivation rec {
       packageName = pname;
     };
     propagateEnv = {
-      GIO_EXTRA_MODULES = "%out%/lib/gio/modules";
+      GIO_EXTRA_MODULES = "@out@/lib/gio/modules";
     };
   };
 
diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
index dc4ef59117b5..1f45849e0461 100644
--- a/pkgs/development/libraries/librsvg/default.nix
+++ b/pkgs/development/libraries/librsvg/default.nix
@@ -77,8 +77,8 @@ stdenv.mkDerivation rec {
       packageName = pname;
     };
     propagateEnv = {
-      GDK_PIXBUF_MODULE_FILE = "%out%/${gdk-pixbuf.cacheFile}";
-      GI_TYPELIB_PATH = "%out%/lib/girepository-1.0";
+      GDK_PIXBUF_MODULE_FILE = "@out@/${gdk-pixbuf.cacheFile}";
+      GI_TYPELIB_PATH = "@out@/lib/girepository-1.0";
     };
   };
 
diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index 28bc5f3bfdc2..0e142cf1023b 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -55,7 +55,7 @@ in stdenv.mkDerivation rec {
       packageName = pname;
     };
     propagateEnv = {
-      GI_TYPELIB_PATH = "%out%/lib/girepository-1.0";
+      GI_TYPELIB_PATH = "@out@/lib/girepository-1.0";
     };
   };
 
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 70e8e8a11ec0..77eab41278ef 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -163,8 +163,8 @@ stdenv.mkDerivation rec {
   qtDocPrefix = "share/doc/qt-${qtCompatVersion}";
   passthru = {
     propagateEnv = {
-      QT_PLUGIN_PATH = "%bin%/${qtPluginPrefix}";
-      # QML2_IMPORT_PATH = "%bin%/${qtQmlPrefix}";
+      QT_PLUGIN_PATH = "@bin@/${qtPluginPrefix}";
+      # QML2_IMPORT_PATH = "@bin@/${qtQmlPrefix}";
     };
   };
 
diff --git a/pkgs/development/libraries/qt-5/modules/qtcharts.nix b/pkgs/development/libraries/qt-5/modules/qtcharts.nix
index ba6a45c4e5ef..14ebe8d69948 100644
--- a/pkgs/development/libraries/qt-5/modules/qtcharts.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtcharts.nix
@@ -6,8 +6,8 @@ qtModule {
   outputs = [ "out" "dev" "bin" ];
   passthru = {
     propagateEnv = {
-      QT_PLUGIN_PATH = "%bin%/${qtbase.qtPluginPrefix}";
-      QML2_IMPORT_PATH = "%bin%/${qtbase.qtQmlPrefix}";
+      QT_PLUGIN_PATH = "@bin@/${qtbase.qtPluginPrefix}";
+      QML2_IMPORT_PATH = "@bin@/${qtbase.qtQmlPrefix}";
     };
   };
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix
index feedbb619c12..889b56f268f4 100644
--- a/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix
@@ -25,8 +25,8 @@ qtModule {
   ];
   passthru = {
     propagateEnv = {
-      QT_PLUGIN_PATH = "%bin%/${qtbase.qtPluginPrefix}";
-      QML2_IMPORT_PATH = "%bin%/${qtbase.qtQmlPrefix}";
+      QT_PLUGIN_PATH = "@bin@/${qtbase.qtPluginPrefix}";
+      QML2_IMPORT_PATH = "@bin@/${qtbase.qtQmlPrefix}";
     };
   };
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
index 6988483f4dcc..6919ed9328f5 100644
--- a/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
@@ -15,8 +15,8 @@ qtModule {
   NIX_LDFLAGS = optionalString (stdenv.isDarwin) "-lobjc";
   passthru = {
     propagateEnv = {
-      QT_PLUGIN_PATH = "%bin%/${qtbase.qtPluginPrefix}";
-      QML2_IMPORT_PATH = "%bin%/${qtbase.qtQmlPrefix}";
+      QT_PLUGIN_PATH = "@bin@/${qtbase.qtPluginPrefix}";
+      QML2_IMPORT_PATH = "@bin@/${qtbase.qtQmlPrefix}";
     };
   };
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtquickcontrols2.nix b/pkgs/development/libraries/qt-5/modules/qtquickcontrols2.nix
index 4c117005b9b6..e2794c6ccb7e 100644
--- a/pkgs/development/libraries/qt-5/modules/qtquickcontrols2.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtquickcontrols2.nix
@@ -6,8 +6,8 @@ qtModule {
   outputs = [ "out" "dev" "bin" ];
   passthru = {
     propagateEnv = {
-      # QT_PLUGIN_PATH = "%bin%/${qtbase.qtPluginPrefix}";
-      QML2_IMPORT_PATH = "%bin%/${qtbase.qtQmlPrefix}";
+      # QT_PLUGIN_PATH = "@bin@/${qtbase.qtPluginPrefix}";
+      QML2_IMPORT_PATH = "@bin@/${qtbase.qtQmlPrefix}";
     };
   };
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtsvg.nix b/pkgs/development/libraries/qt-5/modules/qtsvg.nix
index 3786845c298f..827d0f4c1ec9 100644
--- a/pkgs/development/libraries/qt-5/modules/qtsvg.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtsvg.nix
@@ -6,8 +6,8 @@ qtModule {
   outputs = [ "out" "dev" "bin" ];
   passthru = {
     propagateEnv = {
-      QT_PLUGIN_PATH = "%bin%/${qtbase.qtPluginPrefix}";
-      # QML2_IMPORT_PATH = "%bin%/${qtbase.qtQmlPrefix}";
+      QT_PLUGIN_PATH = "@bin@/${qtbase.qtPluginPrefix}";
+      # QML2_IMPORT_PATH = "@bin@/${qtbase.qtQmlPrefix}";
     };
   };
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtwayland.nix b/pkgs/development/libraries/qt-5/modules/qtwayland.nix
index 1d191b031bd4..0a848b2b11b8 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwayland.nix
@@ -8,8 +8,8 @@ qtModule {
   outputs = [ "out" "dev" "bin" ];
   passthru = {
     propagateEnv = {
-      QT_PLUGIN_PATH = "%bin%/${qtbase.qtPluginPrefix}";
-      QML2_IMPORT_PATH = "%bin%/${qtbase.qtQmlPrefix}";
+      QT_PLUGIN_PATH = "@bin@/${qtbase.qtPluginPrefix}";
+      QML2_IMPORT_PATH = "@bin@/${qtbase.qtQmlPrefix}";
     };
   };
 }
