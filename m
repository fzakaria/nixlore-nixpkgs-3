From: "Okina Matara" <okinan@chiru.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] lutris: Add more dependencies, restructure
Date: Fri, 15 Jun 2018 18:19:18 +0000
Message-ID: <42075.patch.d8ef78b36924@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075/commits/d8ef78b36924a01556ecec0eb3f21437935d31d3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lutris/default.nix | 91 +++++++++++++++++------
 1 file changed, 69 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index 8f50e52ff106..3903fcbec01c 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -1,28 +1,56 @@
-{ stdenv, pkgs, buildFHSUserEnv, makeDesktopItem, fetchFromGitHub
-, wrapGAppsHook, python3 }:
+{ stdenv, pkgs, buildFHSUserEnv, makeDesktopItem, fetchFromGitHub, fetchpatch
+, wrapGAppsHook, python2Packages, python3Packages }:
 
 let
-  inherit (python3.pkgs) buildPythonApplication evdev pyyaml pyxdg pygobject3
-    dbus-python;
-
-  deps = with pkgs; with xorg; [
-    stdenv.cc.cc gtk2 gtk3 gobjectIntrospection gdk_pixbuf cairo glib pango zlib
-    openssl python3 polkit wine desktop-file-utils hicolor-icon-theme cabextract
-    evdev pyxdg pyyaml pygobject3 dbus-python sqlite xrandr xterm libX11 libGL
-    libXrandr libxml2 SDL alsaLib dbus pulseaudio harfbuzz freetype psmisc atk
-    bluez ffmpeg libao libGLU_combined pcre gettext libpthreadstubs libXext
-    libXxf86vm libXinerama libSM readline openal libXdmcp portaudio libusb
-    libevdev curl qt5.qtbase vulkan-loader libpulseaudio graphite2 libsndfile
+  qt5Deps = with pkgs; with qt5; [ qtbase qtmultimedia ];
+  gnome2Deps = with pkgs; with gnome2; [ libglade gtkglext ];
+  gnome3Deps = with pkgs; with gnome3; [ zenity ];
+  python2Deps = with pkgs; with python2Packages; [ pygtk ];
+
+  python3Deps = with pkgs; with python3Packages; [
+    evdev pyyaml pyxdg pygobject3 pyqt5 dbus-python
+  ];
+
+  xorgDeps = with pkgs; with xorg; [
+    libX11 libXrender libXrandr libxcb libXmu libpthreadstubs libXext libXdmcp
+    libXxf86vm libXinerama libSM xrandr
   ];
 
-  lutris = buildPythonApplication rec {
+  deps = with pkgs; [
+    # Common
+    libGL libGLU_combined libsndfile libtheora libogg libvorbis libopus libGLU
+    libpcap libpulseaudio libao libusb libevdev libudev libgcrypt libxml2 libusb
+    zlib alsaLib glib zziplib keyutils bash cabextract freetype curl unzip dbus
+    coreutils readline SDL SDL2 graphite2 gtk2 gtk3
+
+    # Lutris
+    gobjectIntrospection gdk_pixbuf pango openssl sqlite xterm
+
+    # Adventure Game Studio
+    allegro dumb
+
+    # Desmume
+    lua agg soundtouch openal desktop-file-utils pangox_compat atk
+
+    # DGen
+    # TODO: libarchive is broken
+
+    # Dolphin
+    bluez ffmpeg gettext portaudio wxGTK30 miniupnpc mbedtls lzo sfml gsm
+    wavpack gnutls-kdh orc nettle gmp pcre vulkan-loader
+
+    # WINE
+    wine perl which p7zip gnused gnugrep
+  ] ++ qt5Deps
+    ++ gnome2Deps
+    ++ gnome3Deps
+    ++ python2Deps
+    ++ python3Deps
+    ++ xorgDeps;
+
+  lutris = python3Packages.buildPythonApplication rec {
     name = "lutris-${version}";
     version = "v0.4.18";
-    enableParallelBuilding = true;
-    nativeBuildInputs = [ wrapGAppsHook ];
-    propagatedBuildInputs = deps;
-    fullPath = stdenv.lib.makeLibraryPath deps;
-    preConfigure = "export HOME=$PWD";
 
     src = fetchFromGitHub {
       owner = "lutris";
@@ -31,6 +59,18 @@ let
       sha256 = "1pgvk3qaaph1dlkrc5cq2jifr3yqlhnqsfa0wkaqzssh9acd5q9b";
     };
 
+    patches = [(fetchpatch {
+      url = "https://github.com/lutris/lutris/commit/403a83e18690511cb723f883254c86081870f050.patch";
+      sha256 = "1zc45jgaqvpqgr6f9mkqzcwx48lffrjkp7zfk0fz4l2a05jim6hm";
+    })];
+
+    enableParallelBuilding = true;
+    nativeBuildInputs = [ wrapGAppsHook ];
+    propagatedBuildInputs = deps;
+    python2Path = python2Deps;
+    fullPath = stdenv.lib.makeLibraryPath deps;
+    preConfigure = "export HOME=$PWD";
+
     makeWrapperArgs = [
       "--prefix LD_LIBRARY_PATH : ${fullPath}:$out/lib"
       "--set GI_TYPELIB_PATH $GI_TYPELIB_PATH"
@@ -38,6 +78,12 @@ let
       "--suffix XDG_DATA_DIRS : $XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"
     ];
 
+    postInstall = ''
+      mkdir -p $out/lib
+      ln -sf ${pkgs.gsm}/lib/libgsm.so $out/lib/libgsm.so.1
+      mv $out/bin/lutris $out/bin/lutris-${version}
+    '';
+
     meta = with stdenv.lib; {
       homepage = "https://lutris.net";
       description = "Open Source gaming platform for GNU/Linux";
@@ -59,11 +105,12 @@ let
   };
 in buildFHSUserEnv rec {
   name = "lutris";
-  runScript = "lutris";
+  runScript = "lutris-${lutris.version}";
   targetPkgs = pkgs: [ lutris ];
 
   extraInstallCommands = ''
-    mkdir -p $out/share/applications
-    cp ${desktopItem}/share/applications/* $out/share/applications
+    mkdir -p $out/share
+    cp -r ${desktopItem}/share/applications $out/share
+    ln -sf ${lutris}/share/icons $out/share
   '';
 }
