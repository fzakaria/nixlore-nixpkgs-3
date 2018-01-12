From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pillow: 4.3.0 -> 5.0.0
Date: Fri, 12 Jan 2018 11:38:32 +0000
Message-ID: <33778.patch.a82579eef6e4@nixpkgs.nixlore.dev>
In-Reply-To: <33778@nixpkgs.nixlore.dev>
References: <33778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33778/commits/a82579eef6e4cd4db814e4caa2cba2a56a683cd6
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pillow/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index 4be9c911f71a..b3c84a1ce0c8 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -1,14 +1,15 @@
 { stdenv, buildPythonPackage, fetchPypi, isPyPy,
   nose, olefile,
-  freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11}:
+  freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, pytestrunner, pytest,
+  tk, libX11}:
 buildPythonPackage rec {
   pname = "Pillow";
-  version = "4.3.0";
+  version = "5.0.0";
   name = "${pname}-${version}";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "a97c715d44efd5b4aa8d739b8fad88b93ed79f1b33fc2822d5802043f3b1b527";
+    sha256 = "1fz1n1cq65dqdbiwy1cn8l21amqbzq18rdmmcr670ks24dn9vwhj";
   };
 
   doCheck = !stdenv.isDarwin && !isPyPy;
@@ -22,7 +23,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ olefile ];
 
   buildInputs = [
-    freetype libjpeg zlib libtiff libwebp tcl nose lcms2 ]
+    freetype libjpeg zlib libtiff libwebp tcl nose lcms2 pytestrunner pytest ]
     ++ stdenv.lib.optionals (isPyPy) [ tk libX11 ];
 
   # NOTE: we use LCMS_ROOT as WEBP root since there is not other setting for webp.
