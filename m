From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tree-wide: disable pulseaudio to make pulseaudio non-users happy by default
Date: Fri, 16 Feb 2018 14:39:29 +0000
Message-ID: <35041.patch.10b586b25595@nixpkgs.nixlore.dev>
In-Reply-To: <35041@nixpkgs.nixlore.dev>
References: <35041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35041/commits/10b586b2559537c366f7b68ea2206a548efaa837
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/libmatemixer/default.nix   |  2 +-
 .../mate/mate-settings-daemon/default.nix     |  2 +-
 pkgs/top-level/all-packages.nix               | 26 +++++++++----------
 3 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/desktops/mate/libmatemixer/default.nix b/pkgs/desktops/mate/libmatemixer/default.nix
index 20cf71c7554d..3fb06c47be71 100644
--- a/pkgs/desktops/mate/libmatemixer/default.nix
+++ b/pkgs/desktops/mate/libmatemixer/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, pkgconfig, intltool, glib
 , alsaSupport ? stdenv.isLinux, alsaLib
-, pulseaudioSupport ? stdenv.config.pulseaudio or true, libpulseaudio
+, pulseaudioSupport ? stdenv.config.pulseaudio or false, libpulseaudio
 , ossSupport ? false
  }:
 
diff --git a/pkgs/desktops/mate/mate-settings-daemon/default.nix b/pkgs/desktops/mate/mate-settings-daemon/default.nix
index 86eec907651c..ca2da074ce89 100644
--- a/pkgs/desktops/mate/mate-settings-daemon/default.nix
+++ b/pkgs/desktops/mate/mate-settings-daemon/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pkgconfig, intltool, glib, dbus_glib, libxklavier, libcanberra_gtk3, libnotify, nss, polkit, gnome3, mate, wrapGAppsHook
-, pulseaudioSupport ? stdenv.config.pulseaudio or true, libpulseaudio
+, pulseaudioSupport ? stdenv.config.pulseaudio or false, libpulseaudio
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7995ece76a5..9e12038b753c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -415,7 +415,7 @@ with pkgs;
     automationSupport = config.aegisub.automationSupport or true;
     openalSupport     = config.aegisub.openalSupport or false;
     alsaSupport       = config.aegisub.alsaSupport or true;
-    pulseaudioSupport = config.aegisub.pulseaudioSupport or true;
+    pulseaudioSupport = config.aegisub.pulseaudioSupport or false;
     portaudioSupport  = config.aegisub.portaudioSupport or false;
   };
 
@@ -1418,7 +1418,7 @@ with pkgs;
   };
 
   blueman = callPackage ../tools/bluetooth/blueman {
-    withPulseAudio = config.pulseaudio or true;
+    withPulseAudio = config.pulseaudio or false;
   };
 
   bmrsa = callPackage ../tools/security/bmrsa/11.nix { };
@@ -8538,7 +8538,7 @@ with pkgs;
     libmodplug = if stdenv.isDarwin then null else libmodplug;
     libvpx = if stdenv.isDarwin then null else libvpx;
     openal = if stdenv.isDarwin then null else openal;
-    libpulseaudio = if stdenv.isDarwin then null else libpulseaudio;
+    libpulseaudio = if config.pulseaudio or false then libpulseaudio else null;
     samba = if stdenv.isDarwin then null else samba;
     vid-stab = if stdenv.isDarwin then null else vid-stab;
     x265 = if stdenv.isDarwin then null else x265;
@@ -9254,7 +9254,7 @@ with pkgs;
   libagar_test = callPackage ../development/libraries/libagar/libagar_test.nix { };
 
   libao = callPackage ../development/libraries/libao {
-    usePulseAudio = config.pulseaudio or stdenv.isLinux;
+    usePulseAudio = config.pulseaudio or false;
     inherit (darwin.apple_sdk.frameworks) CoreAudio CoreServices AudioUnit;
   };
 
@@ -10578,7 +10578,7 @@ with pkgs;
   pangoxsl = callPackage ../development/libraries/pangoxsl { };
 
   pcaudiolib = callPackage ../development/libraries/pcaudiolib {
-    pulseaudioSupport = config.pulseaudio or true;
+    pulseaudioSupport = config.pulseaudio or false;
   };
 
   pcg_c = callPackage ../development/libraries/pcg-c { };
@@ -11037,7 +11037,7 @@ with pkgs;
     openglSupport = mesaSupported;
     alsaSupport = stdenv.isLinux;
     x11Support = !stdenv.isCygwin;
-    pulseaudioSupport = config.pulseaudio or stdenv.isLinux;
+    pulseaudioSupport = config.pulseaudio or false;
     inherit (darwin.apple_sdk.frameworks) OpenGL CoreAudio CoreServices AudioUnit Kernel Cocoa;
   };
 
@@ -11063,7 +11063,7 @@ with pkgs;
     x11Support = !stdenv.isCygwin;
     waylandSupport = stdenv.isLinux;
     udevSupport = stdenv.isLinux;
-    pulseaudioSupport = config.pulseaudio or stdenv.isLinux;
+    pulseaudioSupport = config.pulseaudio or false;
     inherit (darwin.apple_sdk.frameworks) AudioUnit Cocoa CoreAudio CoreServices ForceFeedback OpenGL;
   };
 
@@ -14503,7 +14503,7 @@ with pkgs;
 
   bomi = libsForQt5.callPackage ../applications/video/bomi {
     youtube-dl = pythonPackages.youtube-dl;
-    pulseSupport = config.pulseaudio or true;
+    pulseSupport = config.pulseaudio or false;
     ffmpeg = ffmpeg_2;
   };
 
@@ -14716,7 +14716,7 @@ with pkgs;
   ddgr = callPackage ../applications/misc/ddgr { };
 
   deadbeef = callPackage ../applications/audio/deadbeef {
-    pulseSupport = config.pulseaudio or true;
+    pulseSupport = config.pulseaudio or false;
   };
 
   deadbeef-mpris2-plugin = callPackage ../applications/audio/deadbeef/plugins/mpris2.nix { };
@@ -15632,7 +15632,7 @@ with pkgs;
   gv = callPackage ../applications/misc/gv { };
 
   guvcview = callPackage ../os-specific/linux/guvcview {
-    pulseaudioSupport = config.pulseaudio or true;
+    pulseaudioSupport = config.pulseaudio or false;
     ffmpeg = ffmpeg_2;
   };
 
@@ -16584,7 +16584,7 @@ with pkgs;
 
   obs-studio = libsForQt5.callPackage ../applications/video/obs-studio {
     alsaSupport = stdenv.isLinux;
-    pulseaudioSupport = config.pulseaudio or true;
+    pulseaudioSupport = config.pulseaudio or false;
   };
 
   octoprint = callPackage ../applications/misc/octoprint { };
@@ -17686,7 +17686,7 @@ with pkgs;
     stdenv = stdenv_32bit;
     inherit (gnome2) libIDL;
     enableExtensionPack = config.virtualbox.enableExtensionPack or false;
-    pulseSupport = config.pulseaudio or true;
+    pulseSupport = config.pulseaudio or false;
   };
 
   virtualboxHardened = lowPrio (virtualbox.override {
@@ -20317,7 +20317,7 @@ with pkgs;
       cairoSupport = true;
       cursesSupport = true;
       saneSupport = true;
-      pulseaudioSupport = config.pulseaudio or stdenv.isLinux;
+      pulseaudioSupport = config.pulseaudio or false;
       udevSupport = true;
       xineramaSupport = true;
       xmlSupport = true;
