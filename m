From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.datalad-core: cleanup, fix on darwin
Date: Wed, 30 Dec 2026 00:56:32 +0000
Message-ID: <609227.patch.7a37ca1ca075@nixpkgs.nixlore.dev>
In-Reply-To: <609227@nixpkgs.nixlore.dev>
References: <609227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609227/commits/7a37ca1ca075c1aead7ac79289a08a483a1d7af3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230005632.ITHdNsOsddEX_W_fchfY7l4oynqhVazAHrH4UbtTKB0@z>

---
 .../python-modules/datalad-core/default.nix   | 26 ++++++++++++++-----
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/datalad-core/default.nix b/pkgs/development/python-modules/datalad-core/default.nix
index 462f0638334f..82bf23678633 100644
--- a/pkgs/development/python-modules/datalad-core/default.nix
+++ b/pkgs/development/python-modules/datalad-core/default.nix
@@ -1,15 +1,25 @@
 {
+  lib,
   buildPythonPackage,
-  datalad,
-  datasalad,
   fetchgit,
-  git,
-  git-annex,
+
+  # nativeBuildInputs
+  gitMinimal,
+
+  # build-system
   hatch-vcs,
   hatchling,
-  lib,
+
+  # dependencies
+  datalad,
+  datasalad,
   looseversion,
   more-itertools,
+
+  # optional-dependencies
+  git-annex,
+
+  # tests
   pytestCheckHook,
 }:
 
@@ -28,12 +38,12 @@ buildPythonPackage (finalAttrs: {
   env.SETUPTOOLS_SCM_PRETEND_VERSION = "0.3.0";
 
   nativeBuildInputs = [
-    git
+    gitMinimal
   ];
 
   build-system = [
-    hatchling
     hatch-vcs
+    hatchling
   ];
 
   dependencies = [
@@ -61,6 +71,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "datalad_core" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Core library for the datalad-framework";
     homepage = "https://www.datalad.org";
