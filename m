From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] gplates: fix boost / boost::python
Date: Fri, 11 Dec 2026 15:23:34 +0000
Message-ID: <600851.patch.c77fc50996f7@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/c77fc50996f77e798fa90c092a5866cf3c300b08
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152334.UddLRagY-rcEWF1EMgxn5yL9cZVEGQOIzSAbrB1F4us@z>

---
 pkgs/by-name/gp/gplates/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gp/gplates/package.nix b/pkgs/by-name/gp/gplates/package.nix
index 4bc28098d800..e10cf10ef085 100644
--- a/pkgs/by-name/gp/gplates/package.nix
+++ b/pkgs/by-name/gp/gplates/package.nix
@@ -26,13 +26,6 @@ let
       numpy
     ]
   );
-  boost' = boost.override {
-    enablePython = true;
-    inherit python;
-  };
-  cgal' = cgal.override {
-    boost = boost';
-  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gplates";
@@ -57,8 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    boost'
-    cgal'
+    boost
+    cgal
     gdal
     glew
     gmp
@@ -69,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     mpfr
     proj
     python
+    python3.pkgs.boost
     qt6Packages.qt5compat
     qt6Packages.qwt
   ];
