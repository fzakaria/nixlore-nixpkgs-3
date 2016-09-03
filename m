From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teeworlds: use wrapProgram
Date: Sat, 03 Sep 2016 16:47:48 +0000
Message-ID: <18265.patch.40deaa8e7a21@nixpkgs.nixlore.dev>
In-Reply-To: <18265@nixpkgs.nixlore.dev>
References: <18265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18265/commits/40deaa8e7a217502ea2f7b085484b2ad63c3f9dc
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace custom wrapper by wrapProgram tool.
---
 pkgs/games/teeworlds/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/teeworlds/default.nix b/pkgs/games/teeworlds/default.nix
index 4485f7f2b9b7..ea337c208dff 100644
--- a/pkgs/games/teeworlds/default.nix
+++ b/pkgs/games/teeworlds/default.nix
@@ -1,4 +1,6 @@
-{ fetchurl, stdenv, python, alsaLib, libX11, mesa_glu, SDL, lua5, zlib, bam, freetype }:
+{ fetchurl, stdenv, makeWrapper, python, alsaLib
+, libX11, mesa_glu, SDL, lua5, zlib, bam, freetype
+}:
 
 stdenv.mkDerivation rec {
   name = "teeworlds-0.6.3";
@@ -11,7 +13,9 @@ stdenv.mkDerivation rec {
   # we always want to use system libs instead of these
   postPatch = "rm -r other/{freetype,sdl}/{include,lib32,lib64}";
 
-  buildInputs = [ python alsaLib libX11 mesa_glu SDL lua5 zlib bam freetype ];
+  buildInputs = [
+    python makeWrapper alsaLib libX11 mesa_glu SDL lua5 zlib bam freetype
+  ];
 
   buildPhase = ''
     bam -a -v release
@@ -38,12 +42,8 @@ stdenv.mkDerivation rec {
     # that they can access the graphics and sounds.
     for program in $executables
     do
-      mv -v "$out/bin/$program" "$out/bin/.wrapped-$program"
-      cat > "$out/bin/$program" <<EOF
-    #!/bin/sh
-    cd "$out/share/${name}" && exec "$out/bin/.wrapped-$program" "\$@"
-    EOF
-      chmod -v +x "$out/bin/$program"
+      wrapProgram $out/bin/$program \
+        --run "cd $out/share/${name}"
     done
 
     # Copy the documentation.
