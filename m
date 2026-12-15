From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.parso: 0.8.7 -> 0.8.8
Date: Tue, 15 Dec 2026 01:45:57 +0000
Message-ID: <602600.patch.706232d08d31@nixpkgs.nixlore.dev>
In-Reply-To: <602600@nixpkgs.nixlore.dev>
References: <602600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602600/commits/706232d08d31413ba30bf075e3f8ef145840b825
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/davidhalter/parso/compare/v0.8.7...v0.8.8

Changelog: https://github.com/davidhalter/parso/blob/v0.8.8/CHANGELOG.rst
---
 pkgs/development/python-modules/parso/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/parso/default.nix b/pkgs/development/python-modules/parso/default.nix
index 3a9e1e00db85..7396f7ad3c99 100644
--- a/pkgs/development/python-modules/parso/default.nix
+++ b/pkgs/development/python-modules/parso/default.nix
@@ -4,30 +4,24 @@
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
-  pythonAtLeast,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "parso";
-  version = "0.8.7";
+  version = "0.8.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "davidhalter";
     repo = "parso";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vpWoxLIvNt4QQh/r57iAvX3Zebet3mihb5efOWLhYI8=";
+    hash = "sha256-9ZzO1xU93Xj/00RXixLABrSpyPT8KcpfubpZ4oZM/IM=";
   };
 
   build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTests = lib.optionals (pythonAtLeast "3.15") [
-    # Expected exception mismatches
-    "test_python_exception_matches"
-  ];
-
   meta = {
     description = "Python Parser";
     homepage = "https://parso.readthedocs.io/en/latest/";
