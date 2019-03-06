From: "kyren" <kerriganw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stepmania: switch to clangStdenv
Date: Wed, 06 Mar 2019 19:46:06 +0000
Message-ID: <56977.patch.ff6e4b44dc55@nixpkgs.nixlore.dev>
In-Reply-To: <56977@nixpkgs.nixlore.dev>
References: <56977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56977/commits/ff6e4b44dc55ea3d7e0b1331621ea3f67b5e6a69
X-GitHub-Login: kyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stepmania appears to be miscompiled with gcc, fixes #54227
---
 pkgs/games/stepmania/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/stepmania/default.nix b/pkgs/games/stepmania/default.nix
index 4f9406abd835..75d28d467762 100644
--- a/pkgs/games/stepmania/default.nix
+++ b/pkgs/games/stepmania/default.nix
@@ -1,9 +1,9 @@
-{ stdenv, lib, fetchFromGitHub, cmake, nasm
+{ clangStdenv, lib, fetchFromGitHub, cmake, nasm
 , gtk2, glib, ffmpeg, alsaLib, libmad, libogg, libvorbis
 , glew, libpulseaudio, udev
 }:
 
-stdenv.mkDerivation rec {
+clangStdenv.mkDerivation rec {
   name = "stepmania-${version}";
   version = "5.0.12";
 
