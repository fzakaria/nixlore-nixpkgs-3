From: "Ruben Astudillo" <ruben.astud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "stepmania: switch to clangStdenv"
Date: Sun, 03 Mar 2019 05:18:08 +0000
Message-ID: <56765.patch.14627acc57a8@nixpkgs.nixlore.dev>
In-Reply-To: <56765@nixpkgs.nixlore.dev>
References: <56765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56765/commits/14627acc57a8e54ea495512d76d5fba47d465731
X-GitHub-Login: RubenAstudillo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ff6e4b44dc55ea3d7e0b1331621ea3f67b5e6a69.
---
 pkgs/games/stepmania/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/stepmania/default.nix b/pkgs/games/stepmania/default.nix
index 75d28d467762..4f9406abd835 100644
--- a/pkgs/games/stepmania/default.nix
+++ b/pkgs/games/stepmania/default.nix
@@ -1,9 +1,9 @@
-{ clangStdenv, lib, fetchFromGitHub, cmake, nasm
+{ stdenv, lib, fetchFromGitHub, cmake, nasm
 , gtk2, glib, ffmpeg, alsaLib, libmad, libogg, libvorbis
 , glew, libpulseaudio, udev
 }:
 
-clangStdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   name = "stepmania-${version}";
   version = "5.0.12";
 
