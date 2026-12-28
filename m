From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.pyvex: 10.0.8 -> 10.0.10
Date: Mon, 28 Dec 2026 11:41:44 +0000
Message-ID: <608430.patch.8f0c5c13707d@nixpkgs.nixlore.dev>
In-Reply-To: <608430@nixpkgs.nixlore.dev>
References: <608430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608430/commits/8f0c5c13707dd4b6d224241f22345b18f35e9f34
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angr/pyvex/compare/v10.0.8...v10.0.10
---
 .../python-modules/pyvex/default.nix          | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyvex/default.nix b/pkgs/development/python-modules/pyvex/default.nix
index 86057714343a..f97402b0cfcf 100644
--- a/pkgs/development/python-modules/pyvex/default.nix
+++ b/pkgs/development/python-modules/pyvex/default.nix
@@ -4,11 +4,11 @@
   bitstring_4,
   buildPackages,
   buildPythonPackage,
-  cffi,
   cmake,
   fetchFromGitHub,
+  nanobind_3,
   ninja,
-  pyprojectVersionPatchHook,
+  python,
   pytestCheckHook,
   scikit-build-core,
 }:
@@ -17,26 +17,25 @@ buildPythonPackage (finalAttrs: {
   pname = "pyvex";
   # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
   # nixpkgs-update: no auto update
-  version = "10.0.8";
+  version = "10.0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "pyvex";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uBorm371eTLDbjN+wS8+C4SNiy09q5dYLuJLUqW5+rw=";
+    hash = "sha256-eLtOB729MWpQtpMQptuV2FKWmotmrxG7X+9qvkeMOow=";
     fetchSubmodules = true;
   };
 
   build-system = [
-    cffi
+    nanobind_3
     scikit-build-core
   ];
 
   dependencies = [
     # pyvex requires bitstring<5 (uses the removed ConstBitStream API)
     bitstring_4
-    cffi
   ];
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
@@ -44,11 +43,14 @@ buildPythonPackage (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
-    pyprojectVersionPatchHook
   ];
 
   dontUseCmakeConfigure = true;
 
+  cmakeFlags = [
+    (lib.cmakeFeature "nanobind_DIR" "${nanobind_3}/${python.sitePackages}/nanobind/cmake")
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail 'scikit-build-core ~= 1.0.2' scikit-build-core
@@ -64,6 +66,11 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  # Force resolving the package from $out so the compiled extension is importable.
+  preCheck = ''
+    rm -rf pyvex
+  '';
+
   pythonImportsCheck = [ "pyvex" ];
 
   meta = {
@@ -77,6 +84,7 @@ buildPythonPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       connornelson
       fab
+      MishowHD
     ];
   };
 })
