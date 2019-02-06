From: "James D. Trotter" <james@simula.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] mumps: init at 5.1.2
Date: Wed, 06 Feb 2019 19:26:58 +0000
Message-ID: <55358.patch.54c2f41211a9@nixpkgs.nixlore.dev>
In-Reply-To: <55358@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358/commits/54c2f41211a9f58eaf7bbaa7bb9c23c38ee161c1
X-GitHub-Login: jamtrott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/mumps/default.nix  | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/libraries/science/math/mumps/default.nix

diff --git a/pkgs/development/libraries/science/math/mumps/default.nix b/pkgs/development/libraries/science/math/mumps/default.nix
new file mode 100644
index 000000000000..398de0525bd0
--- /dev/null
+++ b/pkgs/development/libraries/science/math/mumps/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchurl, gfortran, blas, liblapack, metis, openmpi, scalapack, scotch }:
+
+stdenv.mkDerivation rec {
+  name = "mumps";
+  version = "5.1.2-p2";
+
+  src = fetchurl {
+    url = "https://bitbucket.org/petsc/pkg-mumps/get/v${version}.tar.gz";
+    sha256 = "0211njml8pxhj69pj5p2vjwvwz94wxzd8knd9yq69z8w7qrs5b4a";
+  };
+
+  patchPhase = ''
+    ln -s Make.inc/Makefile.debian.PAR Makefile.inc
+    substituteInPlace Makefile.inc \
+      --replace "LSCOTCHDIR = /usr/lib" "LSCOTCHDIR = ${scotch}/lib" \
+      --replace "ISCOTCH   = -I/usr/include/scotch" "ISCOTCH   = -I${scotch}/include" \
+      --replace "LMETISDIR = /usr/lib" "LMETISDIR = ${metis}/lib" \
+      --replace "IMETIS    = -I/usr/include/metis" "IMETIS    = -I${metis}/include" \
+      --replace "INCPAR = -I/usr/lib/openmpi/include" "INCPAR = -I${openmpi}/include" \
+      --replace 'LIBPAR = $(SCALAP) $(LAPACK)  -lmpi -lmpi_f77' 'LIBPAR = $(SCALAP) $(LAPACK) -lmpi -lmpi_mpifh' \
+      --replace "SCALAP  = -lscalapack-openmpi -lblacs-openmpi  -lblacsF77init-openmpi -lblacsCinit-openmpi" "SCALAP  = -lscalapack"
+  '';
+
+  buildFlags = [ "all" ];
+
+  installPhase = ''
+    mkdir -p $out/lib
+    cp -R include $out
+    cp lib/*.a $out/lib
+  '';
+
+  buildInputs = [ gfortran blas liblapack metis openmpi scalapack scotch ];
+
+  meta = {
+    description = "A parallel sparse direct solver";
+    homepage = http://mumps-solver.org/;
+    license = stdenv.lib.licenses.cecill-c;
+    platforms = stdenv.lib.platforms.all;
+    maintainers = with stdenv.lib.maintainers; [ jamtrott ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 026a00ac2870..43704c816262 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11704,6 +11704,10 @@ in
 
   mueval = callPackage ../development/tools/haskell/mueval { };
 
+  mumps = callPackage ../development/libraries/science/math/mumps {
+    blas = openblas;
+  };
+
   muparser = callPackage ../development/libraries/muparser { };
 
   mygpoclient = pythonPackages.mygpoclient;
