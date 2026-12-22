From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] python3Packages.fenics-basix: 0.11.0 -> 0.12.0
Date: Tue, 22 Dec 2026 14:24:19 +0000
Message-ID: <605994.patch.3d541f6357a9@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/3d541f6357a96148d6b8936a3587ba491237a81a
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build only the Python interface in python/ and find the installed C++
library with find_package(Basix).

Diff: https://github.com/FEniCS/basix/compare/v0.11.0...v0.12.0
Changelog: https://github.com/FEniCS/basix/releases/tag/v0.12.0
---
 .../python-modules/fenics-basix/default.nix   | 38 +++++++++----------
 pkgs/top-level/python-packages.nix            |  4 +-
 2 files changed, 20 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/fenics-basix/default.nix b/pkgs/development/python-modules/fenics-basix/default.nix
index a3c8265abcf0..f75207805466 100644
--- a/pkgs/development/python-modules/fenics-basix/default.nix
+++ b/pkgs/development/python-modules/fenics-basix/default.nix
@@ -1,14 +1,12 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fenics-basix,
   scikit-build-core,
   nanobind,
   cmake,
   ninja,
   pkg-config,
-  blas,
-  lapack,
   numpy,
   sympy,
   scipy,
@@ -20,15 +18,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fenics-basix";
-  version = "0.11.0";
+  inherit (fenics-basix) version src;
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "fenics";
-    repo = "basix";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-MBrK7O3iQ0XFONebbAFXBom9i985EyTAXrOlSMiIpk8=";
-  };
+  preConfigure = ''
+    cd python
+  '';
 
   dontUseCmakeConfigure = true;
 
@@ -43,20 +38,17 @@ buildPythonPackage (finalAttrs: {
     pkg-config
   ];
 
-  dependencies = [
-    numpy
+  buildInputs = [
+    fenics-basix
   ];
 
-  buildInputs = [
-    blas
-    lapack
+  dependencies = [
+    numpy
   ];
 
-  cmakeFlags = [
-    # Prefer finding BLAS and LAPACK via pkg-config.
-    # Avoid using the Accelerate.framework from the Darwin SDK.
-    # Also, avoid mistaking BLAS for LAPACK.
-    (lib.cmakeBool "BLA_PREFER_PKGCONFIG" true)
+  # The extension links libbasix; keep the C++ library available to dependents.
+  propagatedBuildInputs = [
+    fenics-basix
   ];
 
   pythonImportsCheck = [
@@ -72,10 +64,14 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  preCheck = ''
+    cd ../test
+  '';
+
   meta = {
     homepage = "https://fenicsproject.org";
     downloadPage = "https://github.com/fenics/basix";
-    description = "Finite element definition and tabulation runtime library";
+    description = "Basix Python interface";
     changelog = "https://github.com/fenics/basix/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ qbisi ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 093585a6c842..fe877f25dee4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6215,7 +6215,9 @@ self: super: with self; {
 
   feedparser-sgmllib = callPackage ../development/python-modules/feedparser-sgmllib { };
 
-  fenics-basix = callPackage ../development/python-modules/fenics-basix { };
+  fenics-basix = callPackage ../development/python-modules/fenics-basix {
+    inherit (pkgs) fenics-basix;
+  };
 
   fenics-dolfinx = callPackage ../development/python-modules/fenics-dolfinx { };
 
