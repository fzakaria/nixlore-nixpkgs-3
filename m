From: "Okina Matara" <okinan@chiru.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] lutris: Add more dependencies, minor improvements
Date: Fri, 15 Jun 2018 18:19:16 +0000
Message-ID: <42075.patch.5fbe7e9d5ec0@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075/commits/5fbe7e9d5ec0a50357db59960f9cfec95d0346df
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lutris/default.nix | 37 ++++++++++++-----------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index 9dac4ea14243..8f50e52ff106 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -1,14 +1,28 @@
-{ stdenv, buildFHSUserEnv, makeDesktopItem, fetchFromGitHub, python3, gtk3
-, gobjectIntrospection, wrapGAppsHook, xterm }:
+{ stdenv, pkgs, buildFHSUserEnv, makeDesktopItem, fetchFromGitHub
+, wrapGAppsHook, python3 }:
 
 let
-  inherit (python3.pkgs) buildPythonApplication pyyaml pygobject3 pyxdg evdev;
+  inherit (python3.pkgs) buildPythonApplication evdev pyyaml pyxdg pygobject3
+    dbus-python;
+
+  deps = with pkgs; with xorg; [
+    stdenv.cc.cc gtk2 gtk3 gobjectIntrospection gdk_pixbuf cairo glib pango zlib
+    openssl python3 polkit wine desktop-file-utils hicolor-icon-theme cabextract
+    evdev pyxdg pyyaml pygobject3 dbus-python sqlite xrandr xterm libX11 libGL
+    libXrandr libxml2 SDL alsaLib dbus pulseaudio harfbuzz freetype psmisc atk
+    bluez ffmpeg libao libGLU_combined pcre gettext libpthreadstubs libXext
+    libXxf86vm libXinerama libSM readline openal libXdmcp portaudio libusb
+    libevdev curl qt5.qtbase vulkan-loader libpulseaudio graphite2 libsndfile
+  ];
 
   lutris = buildPythonApplication rec {
     name = "lutris-${version}";
     version = "v0.4.18";
     enableParallelBuilding = true;
     nativeBuildInputs = [ wrapGAppsHook ];
+    propagatedBuildInputs = deps;
+    fullPath = stdenv.lib.makeLibraryPath deps;
+    preConfigure = "export HOME=$PWD";
 
     src = fetchFromGitHub {
       owner = "lutris";
@@ -17,17 +31,8 @@ let
       sha256 = "1pgvk3qaaph1dlkrc5cq2jifr3yqlhnqsfa0wkaqzssh9acd5q9b";
     };
 
-    propagatedBuildInputs = [
-      pyyaml pygobject3 pyxdg evdev gtk3 gobjectIntrospection xterm
-    ];
-
-    postConfigure = ''
-      export HOME=$PWD
-      sed -i "/import traceback/a import gi\ngi.require_version('Gtk', '3.0')" \
-        lutris/util/system.py
-    '';
-
     makeWrapperArgs = [
+      "--prefix LD_LIBRARY_PATH : ${fullPath}:$out/lib"
       "--set GI_TYPELIB_PATH $GI_TYPELIB_PATH"
       "--prefix XDG_DATA_DIRS : $out/share"
       "--suffix XDG_DATA_DIRS : $XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"
@@ -55,11 +60,7 @@ let
 in buildFHSUserEnv rec {
   name = "lutris";
   runScript = "lutris";
-
-  targetPkgs = pkgs: with pkgs; with xorg; [
-    lutris wine xrandr xterm libX11 libXrandr libGL gtk2 gdk_pixbuf cairo pango
-    glib libxml2 SDL alsaLib dbus pulseaudio zlib harfbuzz freetype psmisc
-  ];
+  targetPkgs = pkgs: [ lutris ];
 
   extraInstallCommands = ''
     mkdir -p $out/share/applications
