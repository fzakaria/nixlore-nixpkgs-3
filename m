From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/25] gplates: fix boost / boost::python
Date: Fri, 11 Dec 2026 15:23:43 +0000
Message-ID: <600851.patch.e539f25232ed@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/e539f25232ed79d5f11b6450af1658e528a65ff3
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152343.hnZynbykbRnG7aSxxyCFA0rw06dNLQ_Tic6v4pXg7p4@z>

---
 pkgs/by-name/gp/gplates/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gp/gplates/package.nix b/pkgs/by-name/gp/gplates/package.nix
index 4bc28098d800..21c08c9b8551 100644
--- a/pkgs/by-name/gp/gplates/package.nix
+++ b/pkgs/by-name/gp/gplates/package.nix
@@ -26,13 +26,13 @@ let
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
+  # cgal' = cgal.override {
+  #   boost = boost';
+  # };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gplates";
@@ -57,8 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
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
