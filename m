From: "Okina Matara" <okinan@chiru.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] lutris: Add more dependencies
Date: Fri, 15 Jun 2018 18:19:15 +0000
Message-ID: <42075.patch.46c5bf8f12e4@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075/commits/46c5bf8f12e4a040be68cca20a23e03e819b71dd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lutris/default.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index 13b721fad921..9dac4ea14243 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -1,5 +1,5 @@
 { stdenv, buildFHSUserEnv, makeDesktopItem, fetchFromGitHub, python3, gtk3
-, gobjectIntrospection, wrapGAppsHook, xterm, xrandr }:
+, gobjectIntrospection, wrapGAppsHook, xterm }:
 
 let
   inherit (python3.pkgs) buildPythonApplication pyyaml pygobject3 pyxdg evdev;
@@ -7,7 +7,6 @@ let
   lutris = buildPythonApplication rec {
     name = "lutris-${version}";
     version = "v0.4.18";
-
     enableParallelBuilding = true;
     nativeBuildInputs = [ wrapGAppsHook ];
 
@@ -53,15 +52,17 @@ let
     categories = "Network;Game;Emulator;";
     startupNotify = "false";
   };
-in
-
-buildFHSUserEnv rec {
+in buildFHSUserEnv rec {
   name = "lutris";
-  targetPkgs = pkgs: with pkgs; [ lutris xrandr xterm wine ];
   runScript = "lutris";
 
+  targetPkgs = pkgs: with pkgs; with xorg; [
+    lutris wine xrandr xterm libX11 libXrandr libGL gtk2 gdk_pixbuf cairo pango
+    glib libxml2 SDL alsaLib dbus pulseaudio zlib harfbuzz freetype psmisc
+  ];
+
   extraInstallCommands = ''
-    mkdir -p "$out/share/applications"
-    cp "${desktopItem}/share/applications/"* $out/share/applications
+    mkdir -p $out/share/applications
+    cp ${desktopItem}/share/applications/* $out/share/applications
   '';
 }
