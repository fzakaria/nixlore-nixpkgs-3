From: =?utf-8?q?Nils_ANDR=C3=89-CHANG?= <nils.andre.chang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccextractor: enable ocr support
Date: Thu, 26 Dec 2019 12:27:50 +0000
Message-ID: <76534.patch.65256c699b4e@nixpkgs.nixlore.dev>
In-Reply-To: <76534@nixpkgs.nixlore.dev>
References: <76534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76534/commits/65256c699b4ec380e3a5f4c06a98c87883e72ec8
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to tesseract4

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/video/ccextractor/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/ccextractor/default.nix b/pkgs/applications/video/ccextractor/default.nix
index bc2ac4e4ef2e..1d470e547523 100644
--- a/pkgs/applications/video/ccextractor/default.nix
+++ b/pkgs/applications/video/ccextractor/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchFromGitHub, pkgconfig, cmake
-, glew, glfw3, leptonica, libiconv, tesseract3, zlib }:
+, glew, glfw3, zlib, libiconv
+, ocrSupport ? true, leptonica ? null, tesseract4 ? null }:
 
 with lib;
 stdenv.mkDerivation rec {
@@ -17,7 +18,13 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig cmake ];
 
-  buildInputs = [ glew glfw3 leptonica tesseract3 zlib ] ++ lib.optional (!stdenv.isLinux) libiconv;
+  cmakeFlags = [
+    "-DWITH_OCR=${if ocrSupport then "ON" else "OFF"}"
+  ];
+
+  buildInputs = [ glew glfw3 zlib ]
+    ++ lib.optionals ocrSupport [ leptonica tesseract4 ]
+    ++ lib.optional (!stdenv.isLinux) libiconv;
 
   meta = {
     homepage = "https://www.ccextractor.org";
@@ -29,6 +36,6 @@ stdenv.mkDerivation rec {
     '';
     platforms = platforms.unix;
     license = licenses.gpl2;
-    maintainers = with maintainers; [ titanous ];
+    maintainers = with maintainers; [ nilsirl titanous ];
   };
 }
