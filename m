From: "rushmorem" <rushmore@webenchanter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] torcs: 1.3.5 -> 1.3.7
Date: Fri, 30 Sep 2016 12:02:28 +0000
Message-ID: <19103.patch.d332b914ce02@nixpkgs.nixlore.dev>
In-Reply-To: <19103@nixpkgs.nixlore.dev>
References: <19103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19103/commits/d332b914ce02ebccb3273f4e80aecf95472e6bd4
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change also wraps `torcs` with `mesa` to fix the runtime
crush due to this dependancy which was missing.
---
 pkgs/games/torcs/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/torcs/default.nix b/pkgs/games/torcs/default.nix
index 1b1e877d274d..1ea94a5d2ced 100644
--- a/pkgs/games/torcs/default.nix
+++ b/pkgs/games/torcs/default.nix
@@ -1,13 +1,13 @@
 { fetchurl, stdenv, mesa, freeglut, libX11, plib, openal, freealut, libXrandr, xproto,
 libXext, libSM, libICE, libXi, libXt, libXrender, libXxf86vm, libvorbis,
-libpng, zlib, bash }:
+libpng, zlib, bash, makeWrapper }:
 
 stdenv.mkDerivation rec {
-  name = "torcs-1.3.5";
+  name = "torcs-1.3.7";
 
   src = fetchurl {
     url = "mirror://sourceforge/torcs/${name}.tar.bz2";
-    sha256 = "170ff98smkkv1sk4nbz9w0alhmmbr32djmgbc08lcfhf0lj2ni38";
+    sha256 = "0kdq0sc7dsfzlr0ggbxggcbkivc6yp30nqwjwcaxg9295s3b06wa";
   };
 
   patchPhase = ''
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [ mesa freeglut libX11 plib openal freealut libXrandr xproto
-    libXext libSM libICE libXi libXt libXrender libXxf86vm libpng zlib libvorbis ];
+    libXext libSM libICE libXi libXt libXrender libXxf86vm libpng zlib libvorbis makeWrapper ];
 
   nativeBuildInputs = [ bash ];
 
@@ -23,6 +23,11 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
+  postInstall = ''
+    wrapProgram $out/bin/torcs \
+      --prefix LD_LIBRARY_PATH : ${mesa}/lib
+  '';
+
   meta = {
     description = "Car racing game";
     homepage = http://torcs.sourceforge.net/;
