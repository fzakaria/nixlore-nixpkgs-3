From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/26] obs-studio: fix condition
Date: Fri, 23 Feb 2018 04:04:27 +0000
Message-ID: <35374.patch.2530007d18d2@nixpkgs.nixlore.dev>
In-Reply-To: <35374@nixpkgs.nixlore.dev>
References: <35374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35374/commits/2530007d18d2b03326678fdcb81ca02d0b38b156
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/default.nix | 14 +++++++++-----
 pkgs/top-level/all-packages.nix                |  5 +----
 2 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 1c7a72d95ae1..d83c87c2ad87 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -1,4 +1,5 @@
-{ stdenv
+{ config
+, stdenv
 , fetchFromGitHub
 , cmake
 , fdk_aac
@@ -19,12 +20,15 @@
 , pkgconfig
 , vlc
 
-, alsaSupport ? false
-, alsaLib
-, pulseaudioSupport ? false
-, libpulseaudio
+, alsaSupport ? stdenv.isLinux
+, alsaLib ? null
+, pulseaudioSupport ? config.pulseaudio or stdenv.isLinux
+, libpulseaudio ? null
 }:
 
+assert alsaSupport -> alsaLib != null;
+assert pulseaudioSupport -> libpulseaudio != null;
+
 let
   optional = stdenv.lib.optional;
 in stdenv.mkDerivation rec {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a41c589b692a..6a20eb1a7445 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16735,10 +16735,7 @@ with pkgs;
 
   oblogout = callPackage ../tools/X11/oblogout { };
 
-  obs-studio = libsForQt5.callPackage ../applications/video/obs-studio {
-    alsaSupport = stdenv.isLinux;
-    pulseaudioSupport = config.pulseaudio or true;
-  };
+  obs-studio = libsForQt5.callPackage ../applications/video/obs-studio { };
 
   octoprint = callPackage ../applications/misc/octoprint { };
 
