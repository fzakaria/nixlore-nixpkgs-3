From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Parametrized Lua and wxGTK versions Created bin/aegisub symlink
Date: Sun, 22 Dec 2013 21:07:40 +0000
Message-ID: <1400.patch.82f03658a4e0@nixpkgs.nixlore.dev>
In-Reply-To: <1400@nixpkgs.nixlore.dev>
References: <1400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1400/commits/82f03658a4e08cf79cbca4eaceeeaded4a044c37
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/aegisub/default.nix | 18 ++++++++----------
 pkgs/top-level/all-packages.nix             |  5 ++++-
 2 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
index fe661b9c7252..15f581bddcab 100644
--- a/pkgs/applications/video/aegisub/default.nix
+++ b/pkgs/applications/video/aegisub/default.nix
@@ -1,17 +1,17 @@
 {stdenv, fetchurl
-, libX11, gettext, wxGTK29
+, libX11, gettext, wxGTK
 , libiconv, fontconfig, freetype
 , mesa
 , libass, fftw, ffms
 , ffmpeg, pkgconfig, zlib # Undocumented (?) dependencies
 , spellChecking ? true, hunspell ? null
-, automationSupport ? true, lua5_1 ? null 
+, automationSupport ? true, lua ? null 
 , openalSupport ? false, openal ? null
 , alsaSupport ? true, alsaLib ? null
 }:
 
 assert spellChecking -> (hunspell != null);
-assert automationSupport -> (lua5_1 != null);
+assert automationSupport -> (lua != null);
 assert openalSupport -> (openal != null);
 assert alsaSupport -> (alsaLib != null);
 
@@ -27,9 +27,9 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = with stdenv.lib;
-  [ libX11 gettext wxGTK29 libiconv fontconfig freetype mesa libass fftw ffms ffmpeg pkgconfig zlib ]
+  [ libX11 gettext wxGTK libiconv fontconfig freetype mesa libass fftw ffms ffmpeg pkgconfig zlib ]
   ++ optional spellChecking hunspell
-  ++ optional automationSupport lua5_1
+  ++ optional automationSupport lua
   ++ optional openalSupport openal
   ++ optional alsaSupport alsaLib
   ;
@@ -38,17 +38,15 @@ stdenv.mkDerivation rec {
   
   preConfigure = "cd aegisub"; 
   
+  postInstall = "ln -s $out/bin/aegisub-3.0 $out/bin/aegisub";
+  
   meta = {
     description = "An advanced subtitle editor";
     longDescription = ''
     Aegisub is a free, cross-platform open source tool for creating and modifying subtitles. Aegisub makes it quick and easy to time subtitles to audio, and features many powerful tools for styling them, including a built-in real-time video preview.
     '';
     homepage = http://www.aegisub.org/;
-    license = "BSD"; # The sources are BSD/ISC, but they are linked against GPL'd softwares
+    license = "BSD"; # The Aegisub sources are itself BSD/ISC, but they are linked against GPL'd softwares
     platforms = stdenv.lib.platforms.linux;
   };
 }
-
-# TODO: parametrize lua version
-# TODO: parametrize wxGTK version
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ce725470e65..3e53701940dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -400,7 +400,10 @@ let
 
   aefs = callPackage ../tools/filesystems/aefs { };
 
-  aegisub = callPackage ../applications/video/aegisub { };
+  aegisub = callPackage ../applications/video/aegisub {
+    wxGTK = wxGTK29;
+    lua = lua5_1; 
+  };
 
   aespipe = callPackage ../tools/security/aespipe { };
 
