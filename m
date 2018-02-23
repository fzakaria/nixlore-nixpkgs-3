From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/26] chromium: fix condition
Date: Fri, 23 Feb 2018 04:04:29 +0000
Message-ID: <35374.patch.b2f22145b55e@nixpkgs.nixlore.dev>
In-Reply-To: <35374@nixpkgs.nixlore.dev>
References: <35374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35374/commits/b2f22145b55e1969d4f5aadde560c060e5c48c54
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/common.nix  | 6 +++---
 pkgs/applications/networking/browsers/chromium/default.nix | 6 +++---
 pkgs/top-level/all-packages.nix                            | 1 -
 3 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index bb5a7046dd49..083c83034b45 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -28,7 +28,7 @@
 , gnomeKeyringSupport ? false, libgnome_keyring3 ? null
 , proprietaryCodecs ? true
 , cupsSupport ? true
-, pulseSupport ? false, libpulseaudio ? null
+, pulseaudioSupport ? false, libpulseaudio ? null
 
 , upstream-info
 }:
@@ -131,7 +131,7 @@ let
     ] ++ optional gnomeKeyringSupport libgnome_keyring3
       ++ optionals gnomeSupport [ gnome.GConf libgcrypt ]
       ++ optionals cupsSupport [ libgcrypt cups ]
-      ++ optional pulseSupport libpulseaudio;
+      ++ optional pulseaudioSupport libpulseaudio;
 
     patches = [
       ./patches/nix_plugin_paths_52.patch
@@ -245,7 +245,7 @@ let
       proprietary_codecs = true;
       enable_hangout_services_extension = true;
       ffmpeg_branding = "Chrome";
-    } // optionalAttrs pulseSupport {
+    } // optionalAttrs pulseaudioSupport {
       use_pulseaudio = true;
       link_pulseaudio = true;
     } // (extraAttrs.gnFlags or {}));
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 426161475369..aa9d5dc065ca 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -1,4 +1,4 @@
-{ newScope, stdenv, makeWrapper, makeDesktopItem, ed
+{ config, newScope, stdenv, makeWrapper, makeDesktopItem, ed
 , glib, gtk3, gnome3, gsettings_desktop_schemas
 
 # package customization
@@ -11,7 +11,7 @@
 , enablePepperFlash ? false
 , enableWideVine ? false
 , cupsSupport ? true
-, pulseSupport ? false
+, pulseaudioSupport ? config.pulseaudio or stdenv.isLinux
 , commandLineArgs ? ""
 }:
 
@@ -23,7 +23,7 @@ let
 
     mkChromiumDerivation = callPackage ./common.nix {
       inherit enableNaCl enableHotwording gnomeSupport gnome
-              gnomeKeyringSupport proprietaryCodecs cupsSupport pulseSupport
+              gnomeKeyringSupport proprietaryCodecs cupsSupport pulseaudioSupport
               enableWideVine;
     };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 290507a0119a..64db6494bef0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14736,7 +14736,6 @@ with pkgs;
 
   chromium = callPackage ../applications/networking/browsers/chromium {
     channel = "stable";
-    pulseSupport = config.pulseaudio or true;
     enablePepperFlash = config.chromium.enablePepperFlash or false;
     enableWideVine = config.chromium.enableWideVine or false;
     gnome = gnome2;
