From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] python3Packages.firedrake: 2026.4.1 -> 2026.10.0
Date: Tue, 22 Dec 2026 14:24:25 +0000
Message-ID: <605994.patch.f42b1f99fa7d@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/f42b1f99fa7d154de88a218d2b8378627c549c44
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142425.o4ulfZpiS-GFVyoSHJsIzeYQQDw7rj_VO8cikuhLaj8@z>

Diff: https://github.com/firedrakeproject/firedrake/compare/2026.4.1...2026.10.0
Changelog: https://github.com/firedrakeproject/firedrake/releases/tag/2026.10.0
Assisted-by: Antigravity (Gemini 4 Neon)
---
 .../python-modules/firedrake/default.nix      | 23 +++++++++----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/firedrake/default.nix b/pkgs/development/python-modules/firedrake/default.nix
index dbff6724aa46..b4a4d3bb467e 100644
--- a/pkgs/development/python-modules/firedrake/default.nix
+++ b/pkgs/development/python-modules/firedrake/default.nix
@@ -4,7 +4,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  python,
 
   # build-system
   setuptools,
@@ -17,6 +16,7 @@
   mpi4py,
   firedrake-ufl,
   firedrake-fiat,
+  firedrake-rtree,
   h5py,
   libsupermesh,
   loopy,
@@ -58,28 +58,32 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "firedrake";
-  version = "2026.4.1";
+  version = "2026.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "firedrakeproject";
     repo = "firedrake";
     tag = finalAttrs.version;
-    hash = "sha256-scsxxs9k280R9+mM5CC7aIkKJ8rR1faexnUuMrDO9+k=";
+    hash = "sha256-iAyGmLwgc7hqECeYeXc+7DaHDw/ajkUMu9ShGdI8mA0=";
   };
 
   # relax build-dependency petsc4py
   postPatch = ''
     substituteInPlace pyproject.toml --replace-fail \
-      "petsc4py==3.25.0" "petsc4py"
+      "petsc4py==3.26.0" "petsc4py"
   '';
 
   pythonRelaxDeps = [
     "decorator"
+    "fenics-ufl"
+    "firedrake-fiat"
+    "islpy"
   ];
 
   build-system = [
     cython
+    firedrake-rtree
     libsupermesh
     firedrakePackages.mpi4py
     numpy
@@ -87,6 +91,7 @@ buildPythonPackage (finalAttrs: {
     pybind11
     setuptools
     petsc4py
+    petsctools
     rtree
   ];
 
@@ -100,8 +105,10 @@ buildPythonPackage (finalAttrs: {
     firedrakePackages.mpi4py
     firedrake-ufl
     firedrake-fiat
+    firedrake-rtree
     firedrakePackages.h5py
     immutabledict
+    islpy
     libsupermesh
     loopy
     petsc4py
@@ -119,16 +126,8 @@ buildPythonPackage (finalAttrs: {
     sympy
     # required by script spydump
     matplotlib
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    islpy
   ];
 
-  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    install_name_tool -add_rpath ${libsupermesh}/${python.sitePackages}/libsupermesh/lib \
-      $out/${python.sitePackages}/firedrake/cython/supermeshimpl.cpython-*-darwin.so
-  '';
-
   doCheck = true;
 
   __darwinAllowLocalNetworking = true;
