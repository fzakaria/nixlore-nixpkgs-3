From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-sbom: 0.5.0 -> 0.6.0
Date: Thu, 17 Dec 2026 00:27:02 +0000
Message-ID: <603463.patch.c08eb86dc4f8@nixpkgs.nixlore.dev>
In-Reply-To: <603463@nixpkgs.nixlore.dev>
References: <603463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603463/commits/c08eb86dc4f864e10e927461177afada13872b36
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tox-dev/python-sbom/compare/0.5.0...0.6.0

Changelog: https://github.com/tox-dev/python-sbom/releases/tag/0.6.0
---
 pkgs/development/python-modules/python-sbom/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-sbom/default.nix b/pkgs/development/python-modules/python-sbom/default.nix
index 7cbbd9ccd3a0..a766ffca125d 100644
--- a/pkgs/development/python-modules/python-sbom/default.nix
+++ b/pkgs/development/python-modules/python-sbom/default.nix
@@ -20,6 +20,7 @@
   poetry-core,
   pytest-mock,
   pytestCheckHook,
+  python-sbom-backend,
   scikit-build-core,
   setuptools,
   spdx-tools,
@@ -30,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-sbom";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "python-sbom";
     tag = finalAttrs.version;
-    hash = "sha256-+Hm571vb/5aiSO6DGw/veL8ipW20m3oBTflETaL3vik=";
+    hash = "sha256-w/ICGLbhNnLTKeImwalPAZmBa6AtX0ZR13aExOjNFWI=";
   };
 
   postPatch = ''
@@ -97,11 +98,14 @@ buildPythonPackage (finalAttrs: {
     gitMinimal
     meson-python
     poetry-core
+    python-sbom-backend
     scikit-build-core
     uv-build
     versionCheckHook
   ];
 
+  env.EXAMPLE_BACKEND = "flit_core";
+
   disabledTestPaths = [
     # Require unpackaged build system dependencies
     "tests/examples/cibuildwheel"
