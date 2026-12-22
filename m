From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] python3Packages.fenics-dolfinx: update for dolfinx 0.12.0
Date: Tue, 22 Dec 2026 14:24:22 +0000
Message-ID: <605994.patch.9bb5cc9e668e@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/9bb5cc9e668ec93416f7bca1405c995f53f9364f
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop the fenics-ufl relaxation, add the new test dependencies, and use a
consistent mpi4py build input.
---
 .../python-modules/fenics-dolfinx/default.nix        | 12 +++++++-----
 pkgs/top-level/python-packages.nix                   |  4 +++-
 2 files changed, 10 insertions(+), 6 deletions(-)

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
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 49e48d52ec3d..9b62972429ad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6219,7 +6219,9 @@ self: super: with self; {
     inherit (pkgs) fenics-basix;
   };
 
-  fenics-dolfinx = callPackage ../development/python-modules/fenics-dolfinx { };
+  fenics-dolfinx = callPackage ../development/python-modules/fenics-dolfinx {
+    dolfinx = pkgs.fenics-dolfinx;
+  };
 
   fenics-ffcx = callPackage ../development/python-modules/fenics-ffcx {
     inherit (pkgs) fenics-ffcx;
