From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.jupyter-builder: 1.2.3 -> 1.4.0
Date: Fri, 01 Jan 2027 20:22:58 +0000
Message-ID: <610269.patch.ac6313ab0da6@nixpkgs.nixlore.dev>
In-Reply-To: <610269@nixpkgs.nixlore.dev>
References: <610269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610269/commits/ac6313ab0da684ea0049d95f0b4440e876c70da6
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-opus-5-6
---
 .../python-modules/jupyter-builder/default.nix       | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-builder/default.nix b/pkgs/development/python-modules/jupyter-builder/default.nix
index b356eac765e7..e98066b04228 100644
--- a/pkgs/development/python-modules/jupyter-builder/default.nix
+++ b/pkgs/development/python-modules/jupyter-builder/default.nix
@@ -10,24 +10,26 @@
   # dependencies
   traitlets,
   jupyter-core,
-  tomli,
 
   # tests
   copier,
+  jsonschema,
+  nodejs,
   pytestCheckHook,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "jupyter-builder";
-  version = "1.2.3";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jupyterlab";
     repo = "jupyter-builder";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FUCK2tKzL4sj5kld+Z/b/82RSRbyZjGNAqlwST9XH1w=";
+    hash = "sha256-80s6CopYpvKkTquDw/zra82DeYRxBsBBhhhQE4P6F84=";
   };
 
   build-system = [
@@ -38,13 +40,15 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     traitlets
     jupyter-core
-    tomli
   ];
 
   nativeCheckInputs = [
     copier
+    jsonschema
+    nodejs
     pytestCheckHook
     versionCheckHook
+    writableTmpDirAsHomeHook
   ];
 
   disabledTestPaths = [
