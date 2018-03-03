From: "DarkScythe97" <darknx97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] use fetchFromGitLab
Date: Sat, 03 Mar 2018 03:22:05 +0000
Message-ID: <36238.patch.cba4d7843553@nixpkgs.nixlore.dev>
In-Reply-To: <36238@nixpkgs.nixlore.dev>
References: <36238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36238/commits/cba4d7843553306fb7bac66bbda889003f48d780
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/retroarch/cores.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
index dffc5351d410..bc9c629d897e 100644
--- a/pkgs/misc/emulators/retroarch/cores.nix
+++ b/pkgs/misc/emulators/retroarch/cores.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, cmake, pkgconfig, makeWrapper, python27, retroarch
+{ stdenv, fetchgit, fetchFromGitLab, cmake, pkgconfig, makeWrapper, python27, retroarch
 , alsaLib, fluidsynth, curl, hidapi, mesa, gettext, glib, gtk2, portaudio, SDL
 , ffmpeg, pcre, libevdev, libpng, libjpeg, libudev, libvorbis
 , miniupnpc, sfml, xorg, zlib }:
@@ -217,11 +217,12 @@ in with stdenv.lib.licenses;
 
   higan-sfc = (mkLibRetroCore rec {
 		core = "higan-sfc";
-		src = fetchgit {
-			url = "https://gitlab.com/higan/higan.git";
-			rev = "d3f592013a27cb78f17d84f90a6be6cf6f6af1d1";
-			sha256 = "19d4cbwg8d085xq5lmql4v5l4ckgwqzc59ha5yfgv3w4qfp4dmij";
-		};
+    src = fetchFromGitLab {
+      owner = "higan";
+      repo = "higan";
+      rev = "d3f592013a27cb78f17d84f90a6be6cf6f6af1d1";
+      sha256 = "19d4cbwg8d085xq5lmql4v5l4ckgwqzc59ha5yfgv3w4qfp4dmij";
+    };
     description = "Accurate SNES / Super Famicom emulator";
     license = gpl3;
 	}).override {
