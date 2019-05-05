From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: add useOzone and 'chromiumOzone' variant
Date: Sun, 05 May 2019 21:02:27 +0000
Message-ID: <61008.patch.ded3a323a7f4@nixpkgs.nixlore.dev>
In-Reply-To: <61008@nixpkgs.nixlore.dev>
References: <61008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61008/commits/ded3a323a7f4ff08b5b2c4053d41855dfdd81083
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/common.nix           | 11 +++++++++++
 .../networking/browsers/chromium/default.nix          |  5 ++++-
 pkgs/top-level/all-packages.nix                       |  2 ++
 3 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 4353d2958f58..2596d86e2dde 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -21,10 +21,12 @@
 # optional dependencies
 , libgcrypt ? null # gnomeSupport || cupsSupport
 , libva ? null # useVaapi
+, libxkbcommon, libdrm, wayland # useOzone
 
 # package customization
 , enableNaCl ? false
 , useVaapi ? false
+, useOzone ? false
 , gnomeSupport ? false, gnome ? null
 , gnomeKeyringSupport ? false, libgnome-keyring3 ? null
 , proprietaryCodecs ? true
@@ -130,6 +132,7 @@ let
       ++ optionals cupsSupport [ libgcrypt cups ]
       ++ optional useVaapi libva
       ++ optional pulseSupport libpulseaudio
+      ++ optionals useOzone [ libxkbcommon libdrm wayland ]
       ++ optional (versionAtLeast version "72") jdk.jre;
 
     patches = [
@@ -267,6 +270,14 @@ let
       ffmpeg_branding = "Chrome";
     } // optionalAttrs useVaapi {
       use_vaapi = true;
+    } // optionalAttrs useOzone {
+      use_ozone = true;
+      use_system_minigbm = true;
+      ozone_auto_platforms = false;
+      ozone_platform = "wayland";
+      ozone_platform_wayland = true;
+      ozone_platform_x11 = true;
+      ozone_platform_headless = true;
     } // optionalAttrs pulseSupport {
       use_pulseaudio = true;
       link_pulseaudio = true;
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 5fb0d67a4809..51791e712848 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -2,6 +2,7 @@
 , makeWrapper, ed
 , glib, gtk3, gnome3, gsettings-desktop-schemas
 , libva ? null
+, libglvnd ? null
 , gcc, nspr, nss, patchelfUnstable, runCommand
 , lib
 
@@ -14,6 +15,7 @@
 , enablePepperFlash ? false
 , enableWideVine ? false
 , useVaapi ? false # test video on radeon, before enabling this
+, useOzone ? false
 , cupsSupport ? true
 , pulseSupport ? config.pulseaudio or stdenv.isLinux
 , commandLineArgs ? ""
@@ -36,7 +38,7 @@ in let
     mkChromiumDerivation = callPackage ./common.nix {
       inherit enableNaCl gnomeSupport gnome
               gnomeKeyringSupport proprietaryCodecs cupsSupport pulseSupport
-              useVaapi;
+              useVaapi useOzone;
     };
 
     browser = callPackage ./browser.nix { inherit channel enableWideVine; };
@@ -141,6 +143,7 @@ in stdenv.mkDerivation {
     getWrapperFlags = plugin: "$(< \"${plugin}/nix-support/wrapper-flags\")";
     libPath = stdenv.lib.makeLibraryPath ([]
       ++ stdenv.lib.optional useVaapi libva
+      ++ stdenv.lib.optional useOzone libglvnd
     );
 
   in with stdenv.lib; ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 59cbb9d53000..015e61f0119e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17730,6 +17730,8 @@ in
 
   chromiumDev = lowPrio (chromium.override { channel = "dev"; });
 
+  chromiumOzone = lowPrio (chromium.override { channel = "dev"; useOzone = true; });
+
   chuck = callPackage ../applications/audio/chuck {
     inherit (darwin.apple_sdk.frameworks) AppKit Carbon CoreAudio CoreMIDI CoreServices Kernel;
   };
