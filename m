From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.hyperframe: 6.1.0 -> 6.2.1
Date: Wed, 30 Dec 2026 04:58:21 +0000
Message-ID: <609281.patch.01d673847f75@nixpkgs.nixlore.dev>
In-Reply-To: <609281@nixpkgs.nixlore.dev>
References: <609281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609281/commits/01d673847f75a067cdfd2a7a1c302803c111a8b6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-hyper/hyperframe/compare/v6.1.0...v6.2.1

Changelog: https://github.com/python-hyper/hyperframe/blob/v6.2.1/CHANGELOG.rst
---
 .../python-modules/hyperframe/default.nix     | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/hyperframe/default.nix b/pkgs/development/python-modules/hyperframe/default.nix
index 33b619b0ebf8..841a1c6286a0 100644
--- a/pkgs/development/python-modules/hyperframe/default.nix
+++ b/pkgs/development/python-modules/hyperframe/default.nix
@@ -1,31 +1,38 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
+  setuptools-scm,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "hyperframe";
-  version = "6.1.0";
+  version = "6.2.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-9jCQigCFSnreq9Y4K0OSOkxM1Lgh/LUn5queFTgqOwg=";
+  src = fetchFromGitHub {
+    owner = "python-hyper";
+    repo = "hyperframe";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-x39wvHpoGGhHt7uzB8Z4IlxBSQzGDhlCnYnZCgtFDpw=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "hyperframe" ];
 
   meta = {
+    changelog = "https://github.com/python-hyper/hyperframe/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     description = "HTTP/2 framing layer for Python";
     homepage = "https://github.com/python-hyper/hyperframe/";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
