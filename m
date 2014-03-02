From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arpack: version 3.1.5, fix pkgconfig
Date: Sun, 02 Mar 2014 00:51:37 +0000
Message-ID: <1864.patch.2bd2747a504b@nixpkgs.nixlore.dev>
In-Reply-To: <1864@nixpkgs.nixlore.dev>
References: <1864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1864/commits/2bd2747a504bd6e4ce8ebdc942716a9035b1a239
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/arpack/default.nix            | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/arpack/default.nix b/pkgs/development/libraries/science/math/arpack/default.nix
index 48bbd3aa7853..20b24d10fe60 100644
--- a/pkgs/development/libraries/science/math/arpack/default.nix
+++ b/pkgs/development/libraries/science/math/arpack/default.nix
@@ -1,17 +1,22 @@
 { stdenv, fetchurl, gfortran, openblas }:
 
-let version = "3.1.4";
+let version = "3.1.5";
 in
 stdenv.mkDerivation {
   name = "arpack-${version}";
   src = fetchurl {
     url = "http://forge.scilab.org/index.php/p/arpack-ng/downloads/get/arpack-ng_${version}.tar.gz";
-    sha256 = "0m4cqy3d7fpzx1nac3brhr298qj7vx3fchjdz5b7n0pp616cmcm1";
+    sha256 = "05fmg4m0yri47rzgsl2mnr1qbzrs7qyd557p3v9wwxxw0rwcwsd2";
   };
 
   buildInputs = [ gfortran ];
   propagatedBuildInputs = [ openblas ];
 
+  preConfigure = ''
+    substituteInPlace arpack.pc.in \
+      --replace "@BLAS_LIBS@" "-L${openblas}/lib @BLAS_LIBS@"
+  '';
+
   # Auto-detection fails because gfortran brings in BLAS by default
   configureFlags="--with-blas=-lopenblas --with-lapack=-lopenblas";
 
