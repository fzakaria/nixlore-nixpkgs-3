From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.setuptools-dso: 2.12.3 -> 2.12.4
Date: Sat, 26 Dec 2026 22:25:14 +0000
Message-ID: <607796.patch.fafef4308e7c@nixpkgs.nixlore.dev>
In-Reply-To: <607796@nixpkgs.nixlore.dev>
References: <607796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607796/commits/fafef4308e7c3c8188aacd61434d7d22d9ef1288
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/epics-base/setuptools_dso/compare/2.12.3...2.12.4
---
 .../python-modules/setuptools-dso/default.nix   | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-dso/default.nix b/pkgs/development/python-modules/setuptools-dso/default.nix
index 4c506a4d9547..d37f9e05c472 100644
--- a/pkgs/development/python-modules/setuptools-dso/default.nix
+++ b/pkgs/development/python-modules/setuptools-dso/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -12,16 +11,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "setuptools-dso";
-  version = "2.12.3";
+  version = "2.12.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "epics-base";
     repo = "setuptools_dso";
-    tag = version;
-    hash = "sha256-M2Gca1QA9fuSvnzKLqY/RaN+NBRAiThl0tkdMbrhGVo=";
+    tag = finalAttrs.version;
+    hash = "sha256-oCu+TDLss2Q8mbyun7O5IElnwFUCJPCgNwl2mcYYieU=";
   };
 
   build-system = [ setuptools ];
@@ -31,16 +30,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # distutils.compilers.C.errors.CompileError: command '/nix/store/...-clang-wrapper-21.1.2/bin/clang' failed with exit code 1
-    # fatal error: 'string' file not found
-    "test_cxx"
-  ];
-
   meta = {
     description = "Setuptools extension for building non-Python Dynamic Shared Objects";
     homepage = "https://github.com/mdavidsaver/setuptools_dso";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ marius851000 ];
   };
-}
+})
