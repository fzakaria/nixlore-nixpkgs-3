From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.angr: 10.0.8 -> 10.0.10
Date: Mon, 28 Dec 2026 11:41:46 +0000
Message-ID: <608430.patch.e7040f44fbae@nixpkgs.nixlore.dev>
In-Reply-To: <608430@nixpkgs.nixlore.dev>
References: <608430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608430/commits/e7040f44fbae45779e51b9016dc72bbb232661c3
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angr/angr/compare/v10.0.8...v10.0.10
---
 .../python-modules/angr/default.nix           | 26 ++++++++++---------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
index 8b472673bd57..d3290b9d4ba7 100644
--- a/pkgs/development/python-modules/angr/default.nix
+++ b/pkgs/development/python-modules/angr/default.nix
@@ -9,10 +9,10 @@
   cargo,
   cffi,
   cle,
+  cmake,
   cxxheaderparser,
   fastmcp,
   fetchFromGitHub,
-  fetchpatch,
   gitpython,
   grpcio-tools,
   keystone-engine,
@@ -20,7 +20,9 @@
   mcp,
   msgspec,
   mulpyplexer,
+  nanobind_3,
   networkx,
+  ninja,
   opentelemetry-api,
   platformdirs,
   protobuf,
@@ -35,6 +37,7 @@
   runCommandCC,
   rustc,
   rustPlatform,
+  scikit-build-core,
   setuptools,
   setuptools-rust,
   sortedcontainers,
@@ -48,29 +51,21 @@
 buildPythonPackage (finalAttrs: {
   pname = "angr";
   # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
-  version = "10.0.8";
+  version = "10.0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "angr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xVMxP5wk5niw0z7Z9XV2nMPrq6E1Fqhvdb2veIbcmrQ=";
+    hash = "sha256-7cAD0b06S/QtKEJDAdNaADjDhTRxdrRMDqq1dIbILLo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src pname version;
-    hash = "sha256-99/lRa5ej/p7QGJZNnsAGYb7E9xlCnjjSN6Cfe9BlL0=";
+    hash = "sha256-yv4pGGIh8HimaD2hHU5/u6GNtJPIVd7X228EL5uvy9Y=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "pycparser-3.12-compat.patch";
-      url = "https://github.com/angr/angr/commit/9411b1b87d077d6ab954b0f7e433dc8f466a4857.patch";
-      hash = "sha256-6rzyAs4hlSNY8pSb2Sv9OJbXozxF1+W82cFH1Lr7CLQ=";
-    })
-  ];
-
   pythonRelaxDeps = [
     "cxxheaderparser"
     "lmdb"
@@ -88,10 +83,14 @@ buildPythonPackage (finalAttrs: {
         'getattr(cxxheaderparser.types, "MemberPointer", cxxheaderparser.types.Pointer)'
   '';
 
+  dontUseCmakeConfigure = true;
+
   build-system = [
     grpcio-tools
+    nanobind_3
     protobuf
     pyvex
+    scikit-build-core
     setuptools
     setuptools-rust
     z3-solver
@@ -100,6 +99,8 @@ buildPythonPackage (finalAttrs: {
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
     cargo
+    cmake
+    ninja
     rustc
   ];
 
@@ -184,6 +185,7 @@ buildPythonPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       connornelson
       fab
+      MishowHD
     ];
   };
 })
