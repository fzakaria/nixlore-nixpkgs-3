From: "Stan Papadopoulos" <stan.papadopoulos@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libint: 2.13.1 -> 2.14.1
Date: Tue, 30 Jun 2026 14:57:39 +0000
Message-ID: <537092.patch.ce5a5a184c49@nixpkgs.nixlore.dev>
In-Reply-To: <537092@nixpkgs.nixlore.dev>
References: <537092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537092/commits/ce5a5a184c4991e9b84a0f1a84c55a6ad8194d28
X-GitHub-Login: stanpapa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libint/package.nix | 71 +++++++++++++-----------------
 pkgs/top-level/all-packages.nix    |  4 +-
 2 files changed, 31 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/li/libint/package.nix b/pkgs/by-name/li/libint/package.nix
index 0da12a0eada2..cd229fbe3c52 100644
--- a/pkgs/by-name/li/libint/package.nix
+++ b/pkgs/by-name/li/libint/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   python3,
   gmpxx,
   boost,
@@ -20,7 +19,7 @@
 
   # ERI derivative order for 4-, 3- and 2-centre ERIs.
   # 2nd derivatives are defaults and allow gradients Hessians with density fitting
-  # Setting them to zero disables derivatives.
+  # Setting them to -1 disables integrals.
   eriDeriv ? 2,
   eri3Deriv ? 2,
   eri2Deriv ? 2,
@@ -38,21 +37,16 @@
   eri3OptAm ? (builtins.genList (i: maxAm - 3 - i) (eri3Deriv + 1)),
   eri2OptAm ? (builtins.genList (i: maxAm - 3 - i) (eri2Deriv + 1)),
 
-  # One-Electron integrals of all kinds including multipole integrals.
-  # Libint does not build them and their derivatives by default.
-  enableOneBody ? false,
-  oneBodyDerivOrd ? 2,
+  # Compile with support for up to N-th derivatives of 1-body integrals. Use -1 for OFF.
+  oneBodyDeriv ? 0,
   multipoleOrd ? 4, # Maximum order of multipole integrals, 4=octopoles
 
   # Whether to enable generic code if angular momentum is unsupported
   enableGeneric ? true,
 
-  # Support integrals over contracted Gaussian
-  enableContracted ? true,
-
   # Spherical harmonics/Cartesian orbital conventions
   cartGaussOrd ? "standard", # Ordering of Cartesian basis functions, "standard" is CCA
-  shGaussOrd ? "standard", # Ordering of spherical harmonic basis functions. "standard" is -l to +l, "guassian" is 0, 1, -1, 2, -2, ...
+  shGaussOrd ? "standard", # Ordering of spherical harmonic basis functions. "standard" is -l to +l, "gaussian" is 0, 1, -1, 2, -2, ...
   shellSet ? "standard",
   eri3PureSh ? false, # Transformation of 3-centre ERIs into spherical harmonics
   eri2PureSh ? false, # Transformation of 2-centre ERIs into spherical harmonics
@@ -65,9 +59,12 @@ assert (if enableFortran then !enableSSE else true);
 assert (maxAm >= 1 && maxAm <= 8);
 
 # Check for valid derivative order in ERIs
-assert (eriDeriv >= 0 && eriDeriv <= 4);
-assert (eri2Deriv >= 0 && eri2Deriv <= 4);
-assert (eri3Deriv >= 0 && eri3Deriv <= 4);
+assert (eriDeriv >= -1 && eriDeriv <= 4);
+assert (eri2Deriv >= -1 && eri2Deriv <= 4);
+assert (eri3Deriv >= -1 && eri3Deriv <= 4);
+
+# The C++ API requires at least one class of ERIs
+assert (eriDeriv >= 0 || eri2Deriv >= 0 || eri3Deriv >= 0);
 
 # Ensure valid arguments for generated angular momenta in ERI derivatives are used.
 assert (
@@ -75,11 +72,11 @@ assert (
   && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eriAm)
 );
 assert (
-  builtins.length eri3Am == eriDeriv + 1
+  builtins.length eri3Am == eri3Deriv + 1
   && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eri3Am)
 );
 assert (
-  builtins.length eri2Am == eriDeriv + 1
+  builtins.length eri2Am == eri2Deriv + 1
   && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eri2Am)
 );
 
@@ -89,16 +86,16 @@ assert (
   && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eriOptAm)
 );
 assert (
-  builtins.length eri3OptAm == eriDeriv + 1
+  builtins.length eri3OptAm == eri3Deriv + 1
   && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eri3OptAm)
 );
 assert (
-  builtins.length eri2OptAm == eriDeriv + 1
+  builtins.length eri2OptAm == eri2Deriv + 1
   && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eri2OptAm)
 );
 
 # Ensure a valid derivative order for one-electron integrals
-assert (oneBodyDerivOrd >= 0 && oneBodyDerivOrd <= 4);
+assert (oneBodyDeriv >= -1 && oneBodyDeriv <= 4);
 
 # Check that valid basis shell orders are used, see https://github.com/evaleev/libint/wiki
 assert (
@@ -125,25 +122,15 @@ assert (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libint";
-  version = "2.13.1";
+  version = "2.14.1";
 
   src = fetchFromGitHub {
     owner = "evaleev";
     repo = "libint";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-vXlHnQzmyDImyvO+Fo8v1ux6EXlw7PAdfXDXL+UyNdw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HlufriBSGxAfgSUBHuXE3uopL3veJSZvRXxeWR6SDI4=";
   };
 
-  # TODO: remove after 2.13.1
-  patches = [
-    # temporary fix for CMAKE_INSTALL_LIBDIR
-    (fetchpatch {
-      name = "fix-ep-install-lib-path.patch";
-      url = "https://github.com/evaleev/libint/commit/f47820bd2b8eb1b71b3076249a8f516f1a5316e4.patch";
-      hash = "sha256-igOQ+l5i1dJFE+RD4684lkpG4ZwYEVUvx8/q+Yo8XQE=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     gmpxx
@@ -162,6 +149,11 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     # libint only works with a relative path
     "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-DLIBINT2_ENABLE_ONEBODY=${toString oneBodyDeriv}"
+    "-DLIBINT2_ENABLE_ERI=${toString eriDeriv}"
+    "-DLIBINT2_ENABLE_ERI2=${toString eri2Deriv}"
+    "-DLIBINT2_ENABLE_ERI3=${toString eri3Deriv}"
     "-DLIBINT2_MAX_AM=${toString maxAm}"
     "-DLIBINT2_ERI_MAX_AM=${lib.concatStringsSep ";" (map toString eriAm)}"
     "-DLIBINT2_ERI2_MAX_AM=${lib.concatStringsSep ";" (map toString eri2Am)}"
@@ -170,28 +162,25 @@ stdenv.mkDerivation (finalAttrs: {
     "-DLIBINT2_ERI2_OPT_AM=${lib.concatStringsSep ";" (map toString eri2OptAm)}"
     "-DLIBINT2_ERI3_OPT_AM=${lib.concatStringsSep ";" (map toString eri3OptAm)}"
     "-DLIBINT2_CARTGAUSS_ORDERING=${cartGaussOrd}"
-    "-DLIBINT2_SHGAUSS_ORDERING=${shGaussOrd}"
     "-DLIBINT2_SHELL_SET=${shellSet}"
     "-DLIBINT2_SHGAUSS_ORDERING=${shGaussOrd}"
   ]
   ++ lib.optional enableFMA "-DLIBINT2_GENERATE_FMA=ON"
-  ++ lib.optional (eriDeriv > 0) "-DLIBINT2_ENABLE_ERI=${toString eriDeriv}"
-  ++ lib.optional (eri2Deriv > 0) "-DLIBINT2_ENABLE_ERI2=${toString eri2Deriv}"
-  ++ lib.optional (eri3Deriv > 0) "-DLIBINT2_ENABLE_ERI3=${toString eri3Deriv}"
-  ++ lib.optional enableOneBody "-DLIBINT2_ENABLE_ONEBODY=${toString oneBodyDerivOrd}"
   ++ lib.optional (multipoleOrd > 0) "-DLIBINT2_MULTIPOLE_MAX_ORDER=${toString multipoleOrd}"
   ++ lib.optional enableGeneric "-DLIBINT2_ENABLE_GENERIC_CODE=ON"
-  ++ lib.optional (!enableContracted) "-DLIBINT2_CONTRACTED_INTS=OFF"
   ++ lib.optional eri2PureSh "-DLIBINT2_ERI2_PURE_SH=ON"
   ++ lib.optional eri3PureSh "-DLIBINT2_ERI3_PURE_SH=ON"
   ++ lib.optional enableFortran "-DLIBINT2_ENABLE_FORTRAN=ON"
   ++ lib.optional enableSSE "-DLIBINT2_REALTYPE=libint2::simd::VectorSSEDouble";
 
   # fix the hard-coded path to the basis set directory
-  # that is inserted from `LIBINT_DATADIR_ABSOLUTE`
-  postInstall = ''
-    mv $out$out/include/libint2/basis.h $out/include/libint2/
-    rm -rf $out/nix
+  #
+  # basis.h is generated twice: from the staging area (with the staging path
+  # hard-coded) and then again with the correct path. Skip copying basis.h from
+  # staging, so the one with the correct path ends up in $out.
+  postPatch = ''
+    substituteInPlace src/lib/libint/CMakeLists.txt \
+      --replace-fail 'USE_SOURCE_PERMISSIONS' 'USE_SOURCE_PERMISSIONS PATTERN "basis.h" EXCLUDE'
   '';
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86aaa2256976..7fca7f8641e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2509,10 +2509,8 @@ with pkgs;
       2
       2
     ];
-    enableOneBody = true;
-    oneBodyDerivOrd = 2;
+    oneBodyDeriv = 2;
     enableGeneric = false;
-    enableContracted = false;
     cartGaussOrd = "standard";
     shGaussOrd = "gaussian";
     eri2PureSh = false;
