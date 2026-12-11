From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] gplates: fix boost / boost::python
Date: Fri, 11 Dec 2026 15:23:34 +0000
Message-ID: <600851.patch.87db30db7871@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/87db30db78712e14114d06b0c82dddcbe90f3940
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gplates/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gp/gplates/package.nix b/pkgs/by-name/gp/gplates/package.nix
index 4bc28098d800..a0b5775854a4 100644
--- a/pkgs/by-name/gp/gplates/package.nix
+++ b/pkgs/by-name/gp/gplates/package.nix
@@ -26,13 +26,10 @@ let
       numpy
     ]
   );
-  boost' = boost.override {
+  boost-python = boost.override {
     enablePython = true;
     inherit python;
   };
-  cgal' = cgal.override {
-    boost = boost';
-  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gplates";
@@ -57,8 +54,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    boost'
-    cgal'
+    boost
+    boost-python
+    cgal
     gdal
     glew
     gmp
