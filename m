From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/26] python3Packages.fenics-basix: build against basix
Date: Tue, 22 Dec 2026 14:24:33 +0000
Message-ID: <605994.patch.675fc16c8945@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/675fc16c8945767f03fa0e0cbdbe9f940a0c4d8e
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142433.vDkW5bgmXt3MK6_9wByj_eeCFOFo1cBnTObn35FxnhM@z>

Build only the Python interface in python/ and find the installed C++
library with find_package(Basix). Drop the basix.pc relocation.
---
 .../python-modules/fenics-basix/default.nix   | 54 ++++++-------------
 1 file changed, 16 insertions(+), 38 deletions(-)

diff --git a/pkgs/development/python-modules/fenics-basix/default.nix b/pkgs/development/python-modules/fenics-basix/default.nix
index c37843751170..d07fe3215af3 100644
--- a/pkgs/development/python-modules/fenics-basix/default.nix
+++ b/pkgs/development/python-modules/fenics-basix/default.nix
@@ -1,15 +1,12 @@
 {
   lib,
   buildPythonPackage,
-  python,
-  fetchFromGitHub,
+  basix,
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
@@ -17,20 +14,16 @@
   fenics-ufl,
   pytest-xdist,
   pytestCheckHook,
-  testers,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "fenics-basix";
-  version = "0.12.0";
+  inherit (basix) version src;
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "fenics";
-    repo = "basix";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Fu3XyoUllNIhI1ppgWgtyAk1k3JHYfxYOryjs9Xg6eg=";
-  };
+  preConfigure = ''
+    cd python
+  '';
 
   dontUseCmakeConfigure = true;
 
@@ -45,32 +38,18 @@ buildPythonPackage (finalAttrs: {
     pkg-config
   ];
 
-  dependencies = [
-    numpy
-  ];
-
   buildInputs = [
-    blas
-    lapack
+    basix
   ];
 
-  cmakeFlags = [
-    # Prefer finding BLAS and LAPACK via pkg-config.
-    # Avoid using the Accelerate.framework from the Darwin SDK.
-    # Also, avoid mistaking BLAS for LAPACK.
-    (lib.cmakeBool "BLA_PREFER_PKGCONFIG" true)
+  dependencies = [
+    numpy
   ];
 
-  postInstall = ''
-    sed -i \
-      -e "s|^prefix=.*|prefix=$out|" \
-      -e 's|^exec_prefix=.*|exec_prefix=''${prefix}|' \
-      -e "s|^libdir=.*|libdir=\''${exec_prefix}/${python.sitePackages}/basix/lib|" \
-      -e "s|^includedir=.*|includedir=\''${prefix}/${python.sitePackages}/basix/include|" \
-      "$out/${python.sitePackages}/basix/lib/pkgconfig/basix.pc"
-    mkdir -p "$out/lib/pkgconfig"
-    ln -s "$out/${python.sitePackages}/basix/lib/pkgconfig/basix.pc" "$out/lib/pkgconfig/basix.pc"
-  '';
+  # The extension links libbasix; keep the C++ library available to dependents.
+  propagatedBuildInputs = [
+    basix
+  ];
 
   pythonImportsCheck = [
     "basix"
@@ -85,17 +64,16 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
-  passthru.tests.pkg-config = testers.hasPkgConfigModules {
-    package = finalAttrs.finalPackage;
-  };
+  preCheck = ''
+    cd "$NIX_BUILD_TOP/$sourceRoot/test"
+  '';
 
   meta = {
     homepage = "https://fenicsproject.org";
     downloadPage = "https://github.com/fenics/basix";
-    description = "Finite element definition and tabulation runtime library";
+    description = "Basix Python interface";
     changelog = "https://github.com/fenics/basix/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    pkgConfigModules = [ "basix" ];
     maintainers = with lib.maintainers; [ qbisi ];
   };
 })
