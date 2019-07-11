From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] trilinos: init at 12-14-1
Date: Thu, 11 Jul 2019 22:00:11 +0000
Message-ID: <64643.patch.cfd29b063a2d@nixpkgs.nixlore.dev>
In-Reply-To: <64643@nixpkgs.nixlore.dev>
References: <64643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64643/commits/cfd29b063a2d0d448fd4c6c37aa573fe64ebd4c5
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/trilinos/default.nix         | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 +++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/libraries/science/math/trilinos/default.nix

diff --git a/pkgs/development/libraries/science/math/trilinos/default.nix b/pkgs/development/libraries/science/math/trilinos/default.nix
new file mode 100644
index 000000000000..1b94e0dabde8
--- /dev/null
+++ b/pkgs/development/libraries/science/math/trilinos/default.nix
@@ -0,0 +1,36 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, gfortran
+, mpi
+, blas
+}:
+
+stdenv.mkDerivation rec{
+  version = "12-14-1";
+  name = "trilinos";
+
+  src = fetchFromGitHub {
+    owner = "trilinos";
+    repo = "Trilinos";
+    rev = "trilinos-release-${version}";
+    sha256 = "1366j3x0dszmlal9kswp24kw4bv47i7rf4j6hpngz0zd8zx087kn";
+  };
+
+  nativeBuildInputs = [ cmake gfortran ];
+
+  buildInputs = [ blas ];
+
+  cmakeFlags = [
+    "-DTrilinos_ENABLE_ALL_PACKAGES=ON"
+    "-DBLAS_LIBRARY_DIRS=${blas}/lib"
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/trilinos/Trilinos;
+    license = licenses.bsd3;
+    description = "Object-oriented Solution of large-scale, complex multi-physics engineering and scientific problems";
+    platforms = stdenv.lib.platforms.unix;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69b571d2f921..ee5e90bc1f7d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6368,6 +6368,11 @@ in
 
   trilium = callPackage ../applications/office/trilium { };
 
+  trilinos = callPackage ../development/libraries/science/math/trilinos {
+    mpi = pkgs.openmpi;
+    blas = pkgs.openblas;
+  };
+
   trousers = callPackage ../tools/security/trousers { };
 
   trx = callPackage ../tools/audio/trx { };
