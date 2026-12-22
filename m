From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/27] dolfinx: 0.11.0.post0 -> 0.12.0
Date: Tue, 22 Dec 2026 14:24:18 +0000
Message-ID: <605994.patch.842e44c9ecbd@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/842e44c9ecbd9ca07b952ead307e646e46152f33
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142418.h8DX46RDE84I9V4_JhoA9XUPkqpVd05VtKEMo7ad3j0@z>

Diff: https://github.com/FEniCS/dolfinx/compare/v0.11.0.post0...v0.12.0
Changelog: https://github.com/FEniCS/dolfinx/releases/tag/v0.12.0
Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/do/dolfinx/package.nix           | 19 +++++++++++--------
 .../python-modules/fenics-dolfinx/default.nix | 12 +++++++-----
 2 files changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/do/dolfinx/package.nix b/pkgs/by-name/do/dolfinx/package.nix
index 402f9b7aa820..2f5ee6c2d1f0 100644
--- a/pkgs/by-name/do/dolfinx/package.nix
+++ b/pkgs/by-name/do/dolfinx/package.nix
@@ -25,14 +25,14 @@ let
   );
 in
 stdenv.mkDerivation (finalAttrs: {
-  version = "0.11.0.post0";
+  version = "0.12.0";
   pname = "dolfinx";
 
   src = fetchFromGitHub {
     owner = "fenics";
     repo = "dolfinx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-brmU6AA7lN4TyHjHcg4mHUIj/OvJ16pfspEN95M4oOE=";
+    hash = "sha256-sjC7JCLwI4iIbanlGU/DZpO1fDDdx9YZTBm0i+Hw9kU=";
   };
 
   nativeBuildInputs = [
@@ -61,12 +61,15 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeDir = "../cpp";
 
   cmakeFlags = [
-    (lib.cmakeBool "DOLFINX_ENABLE_ADIOS2" true)
-    (lib.cmakeBool "DOLFINX_ENABLE_PETSC" true)
-    (lib.cmakeBool "DOLFIN_ENABLE_PARMETIS" withParmetis)
-    (lib.cmakeBool "DOLFINX_ENABLE_SCOTCH" true)
-    (lib.cmakeBool "DOLFINX_ENABLE_SLEPC" true)
-    (lib.cmakeBool "DOLFINX_ENABLE_KAHIP" true)
+    (lib.cmakeFeature "DOLFINX_ENABLE_ADIOS2" "ON")
+    (lib.cmakeFeature "DOLFINX_ENABLE_HDF5" "ON")
+    (lib.cmakeFeature "DOLFINX_ENABLE_PETSC" "ON")
+    (lib.cmakeFeature "DOLFINX_ENABLE_PARMETIS" (if withParmetis then "ON" else "OFF"))
+    (lib.cmakeFeature "DOLFINX_ENABLE_SCOTCH" "ON")
+    (lib.cmakeFeature "DOLFINX_ENABLE_SLEPC" "ON")
+    (lib.cmakeFeature "DOLFINX_ENABLE_KAHIP" "ON")
+    # FindSuperLU_DIST requires SuperLU_DIST >= 9.4.0 built with HAVE_PARMETIS (unfree)
+    (lib.cmakeFeature "DOLFINX_ENABLE_SUPERLU_DIST" "OFF")
     (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
     (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
diff --git a/pkgs/development/python-modules/fenics-dolfinx/default.nix b/pkgs/development/python-modules/fenics-dolfinx/default.nix
index 9788809e6039..c193f98eb6ef 100644
--- a/pkgs/development/python-modules/fenics-dolfinx/default.nix
+++ b/pkgs/development/python-modules/fenics-dolfinx/default.nix
@@ -30,6 +30,8 @@
   # nativeCheckInputs
   scipy,
   matplotlib,
+  networkx,
+  packaging,
   pytestCheckHook,
   writableTmpDirAsHomeHook,
   mpiCheckPhaseHook,
@@ -51,6 +53,7 @@ let
       dolfinx = final.callPackage dolfinx.override { inherit withParmetis; };
     }
   );
+  mpi4py' = mpi4py.override { inherit (fenicsPackages) mpi; };
 in
 buildPythonPackage (finalAttrs: {
   inherit (dolfinx)
@@ -60,10 +63,6 @@ buildPythonPackage (finalAttrs: {
   pname = "fenics-dolfinx";
   pyproject = true;
 
-  pythonRelaxDeps = [
-    "fenics-ufl"
-  ];
-
   preConfigure = ''
     cd python
   '';
@@ -73,6 +72,7 @@ buildPythonPackage (finalAttrs: {
   build-system = [
     scikit-build-core
     nanobind
+    mpi4py'
   ];
 
   nativeBuildInputs = [
@@ -96,12 +96,14 @@ buildPythonPackage (finalAttrs: {
     fenicsPackages.slepc
     fenicsPackages.adios2
     fenicsPackages.kahip
-    (mpi4py.override { inherit (fenicsPackages) mpi; })
+    mpi4py'
   ];
 
   nativeCheckInputs = [
     scipy
     matplotlib
+    networkx
+    packaging
     pytestCheckHook
     writableTmpDirAsHomeHook
     mpiCheckPhaseHook
