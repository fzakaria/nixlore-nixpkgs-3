From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/85] teeworlds: add freetype to build inputs
Date: Thu, 06 Oct 2016 05:49:23 +0000
Message-ID: <19284.patch.69ac966f95ad@nixpkgs.nixlore.dev>
In-Reply-To: <19284@nixpkgs.nixlore.dev>
References: <19284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19284/commits/69ac966f95ad117a263ef9084b5cad1c3cfccccc
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes undefined references to functions in the freetype library.

(cherry picked from commit 297008b9593d0be4c0eedb084b0e99cf850ce3a4)
---
 pkgs/games/teeworlds/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/teeworlds/default.nix b/pkgs/games/teeworlds/default.nix
index 5276ec4cc34f..ef74903735d9 100644
--- a/pkgs/games/teeworlds/default.nix
+++ b/pkgs/games/teeworlds/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, python, alsaLib, libX11, mesa, SDL, lua5, zlib, bam }:
+{ fetchurl, stdenv, python, alsaLib, libX11, mesa, SDL, lua5, zlib, bam, freetype }:
 
 stdenv.mkDerivation rec {
   name = "teeworlds-0.6.1";
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   # Note: Teeworlds requires Python 2.x to compile.  Python 3.0 will
   # not work.
-  buildInputs = [ python alsaLib libX11 mesa SDL lua5 zlib bam ];
+  buildInputs = [ python alsaLib libX11 mesa SDL lua5 zlib bam freetype ];
 
   configurePhase = ''
     bam release
