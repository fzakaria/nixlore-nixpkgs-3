From: "derped" <derped@mail.ophanim.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gmic_krita_qt: Remove clutter till I'm sure what's actually wrong.
Date: Fri, 31 May 2019 00:36:58 +0000
Message-ID: <62270.patch.0521968186fa@nixpkgs.nixlore.dev>
In-Reply-To: <62270@nixpkgs.nixlore.dev>
References: <62270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62270/commits/0521968186faf9a84a33fda5f3e0ed02d705dcb5
X-GitHub-Login: d3rped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/gmic_krita_qt/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/graphics/gmic_krita_qt/default.nix b/pkgs/tools/graphics/gmic_krita_qt/default.nix
index 98ec61f57426..9300007dfb50 100644
--- a/pkgs/tools/graphics/gmic_krita_qt/default.nix
+++ b/pkgs/tools/graphics/gmic_krita_qt/default.nix
@@ -62,16 +62,11 @@ in stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkgconfig ];
 
   buildInputs = [
-    qtbase qttools fftw fftw.dev zlib libjpeg libtiff libpng
+    qtbase qttools fftw zlib libjpeg libtiff libpng
     opencv openexr graphicsmagick curl krita
   ];
 
-  NIX_CFLAGS = [ "-L${fftw}/lib" ];
-
-  cmakeFlags = [
-    "-DGMIC_QT_HOST=krita"
-    "-DFFTW3_INCLUDE_DIR=${fftw.dev}/include"
-    ];
+  cmakeFlags = [ "-DGMIC_QT_HOST=krita" ];
 
   installPhase = ''
     mkdir -p $out/bin;
