From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Changing fcitx to be implemented as a wrapper.
Date: Wed, 29 Oct 2014 01:48:52 +0000
Message-ID: <4713.patch.76d89e0f080c@nixpkgs.nixlore.dev>
In-Reply-To: <4713@nixpkgs.nixlore.dev>
References: <4713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4713/commits/76d89e0f080cfc1ff37dc1a905321207bec763e1
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plugin system in fctix is not very nice to work with.  Plugins are
distributed as separate packages, but they must be installed into the
same directory path as fcitx itself.  fcitx doesn't have any sort of
option to look in a different directory path for it's plugins.

For instance, if you install plugins separately like below, there is no
way to tell fcitx where to look for them.

/nix/store/xxxxxxxx-plugin1/lib/fcitx/plugin1.so

/nix/store/xxxxxxxx-plugin2/lib/fcitx/plugin2.so

The only solution is to install the plugins with fcitx itself.  This
commit creates a wrapper fcitx package that makes it possible to enable
or disable plugins.  A user can enable plugins for fcitx much like
enabling plugins for firefox or chrome.

There are also two default fcitx packages available, one with no plugins
and one will all plugins enabled.  This should provide binary packages
for users that don't want to compile fcitx (but still may want to use
plugins).

Currently the only plugin available is the anthy plugin.
---
 pkgs/tools/inputmethods/fcitx/default.nix     | 114 ++++++++++++------
 pkgs/tools/inputmethods/fcitx/fcitx-anthy.nix |  24 ----
 pkgs/top-level/all-packages.nix               |  25 +++-
 3 files changed, 99 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/tools/inputmethods/fcitx/fcitx-anthy.nix

diff --git a/pkgs/tools/inputmethods/fcitx/default.nix b/pkgs/tools/inputmethods/fcitx/default.nix
index 28f6c97949b5..1d2327add4ff 100644
--- a/pkgs/tools/inputmethods/fcitx/default.nix
+++ b/pkgs/tools/inputmethods/fcitx/default.nix
@@ -1,43 +1,81 @@
-{ stdenv, fetchurl, pkgconfig, cmake, intltool, gettext
+{ lib, stdenv, fetchurl, pkgconfig, cmake, intltool, gettext, which
 , libxml2, enchant, isocodes, icu, libpthreadstubs
 , pango, cairo, libxkbfile, libXau, libXdmcp
 , dbus, gtk2, gtk3, qt4
+, plugins ? [ ]
+, enableAnthy ? false
 }:
 
-stdenv.mkDerivation rec {
-  name = "fcitx-4.2.8.5";
-
-  src = fetchurl {
-    url = "http://download.fcitx-im.org/fcitx/${name}_dict.tar.xz";
-    sha256 = "0whv7mnzig4l5v518r200psa1fp3dyl1jkr5z0q13ijzh1bnyggy";
-  };
-
-  patchPhase = ''
-    substituteInPlace src/frontend/qt/CMakeLists.txt \
-      --replace $\{QT_PLUGINS_DIR} $out/lib/qt4/plugins
-  '';
-
-  buildInputs = with stdenv.lib; [
-    cmake enchant pango gettext libxml2 isocodes pkgconfig libxkbfile
-    intltool cairo icu libpthreadstubs libXau libXdmcp
-    dbus gtk2 gtk3 qt4
-  ];
-
-  cmakeFlags = ''
-    -DENABLE_QT_IM_MODULE=ON
-    -DENABLE_GTK2_IM_MODULE=ON
-    -DENABLE_GTK3_IM_MODULE=ON
-    -DENABLE_GIR=OFF
-    -DENABLE_OPENCC=OFF
-    -DENABLE_PRESAGE=OFF
-    -DENABLE_XDGAUTOSTART=OFF
-  '';
-
-  meta = {
-    homepage = "https://code.google.com/p/fcitx/";
-    description = "A Flexible Input Method Framework";
-    license = stdenv.lib.licenses.gpl2;
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = with stdenv.lib.maintainers; [iyzsong];
-  };
-}
+let
+  plugs = plugins;
+in
+  stdenv.mkDerivation rec {
+    name = "fcitx-4.2.8.5";
+
+    src = fetchurl {
+      url = "http://download.fcitx-im.org/fcitx/${name}_dict.tar.xz";
+      sha256 = "0whv7mnzig4l5v518r200psa1fp3dyl1jkr5z0q13ijzh1bnyggy";
+    };
+
+    # Anthy plugin
+    anthyPluginName = "fcitx-anthy-0.2.1";
+    anthyPluginSrc = lib.optional enableAnthy (fetchurl {
+      url = "http://download.fcitx-im.org/fcitx-anthy/${anthyPluginName}.tar.xz";
+      sha256 = "13fpfhhxkzbq53h10i3hifa37nngm47jq361i70z22bgcrs8887x";
+    });
+
+    patchPhase = ''
+      substituteInPlace src/frontend/qt/CMakeLists.txt \
+        --replace $\{QT_PLUGINS_DIR} $out/lib/qt4/plugins
+    '';
+
+    buildInputs = with lib; [
+      cmake enchant pango gettext libxml2 isocodes pkgconfig libxkbfile
+      intltool cairo icu libpthreadstubs libXau libXdmcp
+      dbus gtk2 gtk3 qt4
+      ] 
+      ++ plugs;
+
+    cmakeFlags = ''
+      -DENABLE_QT_IM_MODULE=ON
+      -DENABLE_GTK2_IM_MODULE=ON
+      -DENABLE_GTK3_IM_MODULE=ON
+      -DENABLE_GIR=OFF
+      -DENABLE_OPENCC=OFF
+      -DENABLE_PRESAGE=OFF
+      -DENABLE_XDGAUTOSTART=OFF
+    '';
+
+    postInstall = ''
+      set -e
+      function installPlugin () {
+        pluginSearchString="$1"
+        pluginSrc="$2"
+        pluginName="$3"
+
+        if [[ "$plugins" == *$pluginSearchString* ]] ; then
+          cd $NIX_BUILD_TOP
+          unpackFile "$pluginSrc"
+          cd "$pluginName"
+
+          cmakeConfigurePhase
+          buildPhase
+          make install
+        fi
+      }
+
+      export cmakeFlags="$cmakeFlags -DCMAKE_MODULE_PATH=$prefix/share/cmake/fcitx -DCMAKE_PREFIX_PATH=$prefix -DCMAKE_C_FLAGS=-I$prefix/include -DCMAKE_CXX_FLAGS=-I$prefix/include "
+
+      installPlugin "anthy" "$anthyPluginSrc" "$anthyPluginName"
+    '';
+
+    plugins = plugs;
+
+    meta = {
+      homepage = "https://code.google.com/p/fcitx/";
+      description = "A Flexible Input Method Framework";
+      license = lib.licenses.gpl2;
+      platforms = lib.platforms.linux;
+      maintainers = with lib.maintainers; [cdepillabout iyzsong];
+    };
+  }
diff --git a/pkgs/tools/inputmethods/fcitx/fcitx-anthy.nix b/pkgs/tools/inputmethods/fcitx/fcitx-anthy.nix
deleted file mode 100644
index 2099220f2a1f..000000000000
--- a/pkgs/tools/inputmethods/fcitx/fcitx-anthy.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenv, fetchurl, cmake, fcitx, anthy }:
-
-stdenv.mkDerivation rec {
-  name = "fcitx-anthy-0.2.1";
-
-  meta = with stdenv.lib; {
-    description = "Fcitx Wrapper for anthy";
-    license     = licenses.gpl2Plus;
-    platforms   = platforms.linux;
-    maintainers = with maintainers; [ iyzsong ];
-  };
-
-  src = fetchurl {
-    url = "http://download.fcitx-im.org/fcitx-anthy/${name}.tar.xz";
-    sha256 = "13fpfhhxkzbq53h10i3hifa37nngm47jq361i70z22bgcrs8887x";
-  };
-
-  buildInputs = [ cmake fcitx anthy ];
-
-  preInstall = ''
-    substituteInPlace src/cmake_install.cmake \
-      --replace ${fcitx} $out
-  '';
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 48f9d2298018..64cb2b78d3d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1107,11 +1107,32 @@ let
 
   fakechroot = callPackage ../tools/system/fakechroot { };
 
+  fcitx-configtool = callPackage ../tools/inputmethods/fcitx/fcitx-configtool.nix { };
+
+  # fcitx with no plugins enabled
   fcitx = callPackage ../tools/inputmethods/fcitx { };
 
-  fcitx-anthy = callPackage ../tools/inputmethods/fcitx/fcitx-anthy.nix { };
+  # fcitx with all plugins enabled
+  fcitxWithAllPlugins = callPackage ../tools/inputmethods/fcitx {
+    enableAnthy = true;
+    plugins = [ anthy ];
+  };
 
-  fcitx-configtool = callPackage ../tools/inputmethods/fcitx/fcitx-configtool.nix { };
+  # A wrapper that can be used to define exactly which plugins will be
+  # disabled and enabled.
+  fcitxWrapper = 
+    let 
+      cfg = config.fcitx or {};
+      enableAnthy = cfg.enableAnthy or false;
+    in
+      import ../tools/inputmethods/fcitx/default.nix {
+        inherit lib stdenv fetchurl pkgconfig cmake intltool gettext which;
+        inherit libxml2 enchant isocodes icu pango cairo dbus gtk2 gtk3 qt4;
+        inherit (xorg) libxkbfile libpthreadstubs libXau libXdmcp;
+        enableAnthy = enableAnthy;
+        plugins = 
+          ([ ] ++ lib.optional enableAnthy anthy);
+      };
 
   fcron = callPackage ../tools/system/fcron { };
 
