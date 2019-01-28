From: "Sam Stites" <sam@stites.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add more magma
Date: Mon, 28 Jan 2019 21:52:37 +0000
Message-ID: <54846.patch.d8344e11a28f@nixpkgs.nixlore.dev>
In-Reply-To: <54846@nixpkgs.nixlore.dev>
References: <54846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54846/commits/d8344e11a28f567237dc9424eefbdb305c2a8b76
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/magma/default.nix  | 64 ++++++-------------
 .../libraries/science/math/magma/generic.nix  | 59 +++++++++++++++++
 2 files changed, 78 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/development/libraries/science/math/magma/generic.nix

diff --git a/pkgs/development/libraries/science/math/magma/default.nix b/pkgs/development/libraries/science/math/magma/default.nix
index 8444d88809af..9c6bf02ea771 100644
--- a/pkgs/development/libraries/science/math/magma/default.nix
+++ b/pkgs/development/libraries/science/math/magma/default.nix
@@ -1,46 +1,20 @@
-{ stdenv, fetchurl, cmake, gfortran, cudatoolkit, libpthreadstubs, liblapack }:
-
-with stdenv.lib;
-
-let version = "2.0.2";
-
-in stdenv.mkDerivation {
-  name = "magma-${version}";
-  src = fetchurl {
-    url = "https://icl.cs.utk.edu/projectsfiles/magma/downloads/magma-${version}.tar.gz";
-    sha256 = "0w3z6k1npfh0d3r8kpw873f1m7lny29sz2bvvfxzk596d4h083lk";
-    name = "magma-${version}.tar.gz";
-  };
-
-  buildInputs = [ gfortran cudatoolkit libpthreadstubs liblapack cmake ];
-
-  doCheck = false;
-  #checkTarget = "tests";
-
-  enableParallelBuilding=true;
-
-  # MAGMA's default CMake setup does not care about installation. So we copy files directly.
-  installPhase = ''
-    mkdir -p $out
-    mkdir -p $out/include
-    mkdir -p $out/lib
-    mkdir -p $out/lib/pkgconfig
-    cp -a ../include/*.h $out/include
-    #cp -a sparse-iter/include/*.h $out/include
-    cp -a lib/*.a $out/lib
-    cat ../lib/pkgconfig/magma.pc.in                   | \
-    sed -e s:@INSTALL_PREFIX@:"$out":          | \
-    sed -e s:@CFLAGS@:"-I$out/include":    | \
-    sed -e s:@LIBS@:"-L$out/lib -lmagma -lmagma_sparse": | \
-    sed -e s:@MAGMA_REQUIRED@::                       \
-        > $out/lib/pkgconfig/magma.pc
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Matrix Algebra on GPU and Multicore Architectures";
-    license = licenses.bsd3;
-    homepage = http://icl.cs.utk.edu/magma/index.html;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ ianwookim ];
-  };
+{ callPackage ? (import <nixpkgs> {}).callPackage }:
+
+let
+  generic = args: callPackage (import ./generic.nix args) { };
+
+  magma_2_0_2 = generic
+    { version = "2.0.2"; sha256 = "0w3z6k1npfh0d3r8kpw873f1m7lny29sz2bvvfxzk596d4h083lk"; };
+  magma_2_3_0 = generic
+    { version = "2.3.0"; sha256 = "0256kvfng7i8grrn650mr49nkl7kb04zrgr6jixyb8bsgl2ll2h1"; };
+  magma_2_4_0 = generic
+    { version = "2.4.0"; sha256 = "0kws3ygidlc07xbldbvnz45h2xl4aznv9xd6r0lzs1al56qkkf2f"; };
+in
+{
+  inherit
+    magma_2_0_2
+    magma_2_3_0
+    magma_2_4_0;
+  magma = magma_2_3_0;
 }
+
diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
new file mode 100644
index 000000000000..b532f9f8fefe
--- /dev/null
+++ b/pkgs/development/libraries/science/math/magma/generic.nix
@@ -0,0 +1,59 @@
+{ version
+, sha256
+}:
+
+{ stdenv, fetchurl, cmake, gfortran, cudatoolkit, libpthreadstubs
+, mklSupport ? false, blas ? null, liblapack ? null, mkl ? null
+}:
+
+assert  mklSupport -> mkl != null;
+assert !mklSupport -> blas != null && liblapack != null;
+
+with stdenv.lib;
+
+stdenv.mkDerivation {
+  name = "magma-${version}";
+
+  inherit version;
+
+  src = fetchurl {
+    url = "https://icl.cs.utk.edu/projectsfiles/magma/downloads/magma-${version}.tar.gz";
+    inherit sha256;
+    name = "magma-${version}.tar.gz";
+  };
+
+  buildInputs = [ gfortran cudatoolkit libpthreadstubs cmake ]
+    ++ (if mklSupport then [mkl] else [blas liblapack]);
+
+  doCheck = false;
+  #checkTarget = "tests";
+
+  cmakeFlags = stdenv.lib.optional mklSupport "-DMKLROOT=${mkl} -DMAGMA_WITH_MKL=true";
+
+  enableParallelBuilding=true;
+
+  # MAGMA's default CMake setup does not care about installation. So we copy files directly.
+  installPhase = ''
+    mkdir -p $out
+    mkdir -p $out/include
+    mkdir -p $out/lib
+    mkdir -p $out/lib/pkgconfig
+    cp -a ../include/*.h $out/include
+    #cp -a sparse-iter/include/*.h $out/include
+    cp -a lib/*.a $out/lib
+    cat ../lib/pkgconfig/magma.pc.in                   | \
+    sed -e s:@INSTALL_PREFIX@:"$out":          | \
+    sed -e s:@CFLAGS@:"-I$out/include":    | \
+    sed -e s:@LIBS@:"-L$out/lib -lmagma -lmagma_sparse": | \
+    sed -e s:@MAGMA_REQUIRED@::                       \
+        > $out/lib/pkgconfig/magma.pc
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Matrix Algebra on GPU and Multicore Architectures";
+    license = licenses.bsd3;
+    homepage = http://icl.cs.utk.edu/magma/index.html;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ ianwookim ];
+  };
+}
