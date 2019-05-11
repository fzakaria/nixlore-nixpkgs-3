From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leptonica: enable tests on non-darwin
Date: Sat, 11 May 2019 00:06:33 +0000
Message-ID: <61259.patch.f103b6808f64@nixpkgs.nixlore.dev>
In-Reply-To: <61259@nixpkgs.nixlore.dev>
References: <61259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61259/commits/f103b6808f64fe26b49b5998e6cdfbfccd22a3fe
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/leptonica/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/leptonica/default.nix b/pkgs/development/libraries/leptonica/default.nix
index 5ec9162c5ac1..e5846d78c4be 100644
--- a/pkgs/development/libraries/leptonica/default.nix
+++ b/pkgs/development/libraries/leptonica/default.nix
@@ -1,5 +1,6 @@
 { stdenv, fetchurl, fetchpatch, autoreconfHook, pkgconfig
 , giflib, libjpeg, libpng, libtiff, libwebp, openjpeg, zlib
+, gnuplot
 }:
 
 stdenv.mkDerivation rec {
@@ -14,6 +15,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
   buildInputs = [ giflib libjpeg libpng libtiff libwebp openjpeg zlib ];
 
+  checkInputs = [ gnuplot ];
+  doCheck = !stdenv.isDarwin;
+
   meta = {
     description = "Image processing and analysis library";
     homepage = http://www.leptonica.org/;
