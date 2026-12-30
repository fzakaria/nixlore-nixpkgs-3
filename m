From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyparsing: 3.3.2 -> 3.3.3
Date: Wed, 30 Dec 2026 05:56:10 +0000
Message-ID: <609300.patch.61f56dce9ebf@nixpkgs.nixlore.dev>
In-Reply-To: <609300@nixpkgs.nixlore.dev>
References: <609300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609300/commits/61f56dce9ebffa9fed2f2055a6b798526cdac25f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyparsing/pyparsing/compare/3.3.2...3.3.3

Changelog: https://github.com/pyparsing/pyparsing/blob/3.3.3/CHANGES
---
 .../python-modules/pyparsing/default.nix      | 23 +++++++------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pyparsing/default.nix b/pkgs/development/python-modules/pyparsing/default.nix
index c6f5bcd8274d..91cb25924f3a 100644
--- a/pkgs/development/python-modules/pyparsing/default.nix
+++ b/pkgs/development/python-modules/pyparsing/default.nix
@@ -2,29 +2,27 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
-  flit-core_3,
+  flit-core,
   jinja2,
   pytestCheckHook,
   railroad-diagrams,
   pyparsing,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyparsing";
-  version = "3.3.2";
+  version = "3.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyparsing";
     repo = "pyparsing";
-    tag = version;
-    hash = "sha256-TlYl57JdMJzpCUkHMLiQuCb24UXoNFFTShfqcgrmZm8=";
+    tag = finalAttrs.version;
+    hash = "sha256-ewohx7nMsO8GHwzd8feEoRm3hmjx6nupScBfjki8sp0=";
   };
 
-  nativeBuildInputs = [ flit-core_3 ];
+  build-system = [ flit-core ];
 
-  # circular dependencies with pytest if enabled by default
-  doCheck = false;
   nativeCheckInputs = [
     jinja2
     pytestCheckHook
@@ -33,14 +31,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyparsing" ];
 
-  passthru.tests = {
-    check = pyparsing.overridePythonAttrs (_: {
-      doCheck = true;
-    });
-  };
-
   meta = {
     homepage = "https://github.com/pyparsing/pyparsing";
+    changelog = "https://github.com/pyparsing/pyparsing/blob/${finalAttrs.src.tag}/CHANGES";
     description = "Python library for creating PEG parsers";
     longDescription = ''
       The pyparsing module is an alternative approach to creating and executing
@@ -51,4 +44,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
