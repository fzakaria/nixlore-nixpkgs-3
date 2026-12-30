From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.datalad-next: cleanup, fix on darwin
Date: Wed, 30 Dec 2026 00:56:33 +0000
Message-ID: <609227.patch.de371e8dcd74@nixpkgs.nixlore.dev>
In-Reply-To: <609227@nixpkgs.nixlore.dev>
References: <609227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609227/commits/de371e8dcd748a0d2621159fa9eb99a984a8f974
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datalad-next/default.nix   | 46 +++++++++++++------
 1 file changed, 31 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
index aa66b2447cd7..ee78363f2bc3 100644
--- a/pkgs/development/python-modules/datalad-next/default.nix
+++ b/pkgs/development/python-modules/datalad-next/default.nix
@@ -1,26 +1,36 @@
 {
   lib,
-  annexremote,
   buildPythonPackage,
-  datalad-core,
-  datasalad,
-  distutils,
   fetchFromGitHub,
-  git-annex,
-  git,
+
+  # nativeBuildInputs
+  gitMinimal,
+
+  # build-system
   hatch-vcs,
   hatchling,
+
+  # dependencies
+  annexremote,
+  datalad-core,
+  datasalad,
   humanize,
   more-itertools,
+
+  # optional-dependencies
+  # httpsupport:
+  requests,
+  requests-toolbelt,
+
+  # tests
+  git-annex,
   openssh,
   psutil,
   pytestCheckHook,
-  pythonAtLeast,
-  requests-toolbelt,
-  requests,
   unzip,
   webdavclient3,
   writableTmpDirAsHomeHook,
+  pythonAtLeast,
 }:
 
 buildPythonPackage {
@@ -35,26 +45,29 @@ buildPythonPackage {
     hash = "sha256-uuLempOqrEVuDkb8Bzut+kjH27NdRK0vpXDoPZmcNsY=";
   };
 
-  env.SETUPTOOLS_SCM_PRETEND_VERSION = "1.6.0";
-
   # add "flaky" as marker, since `strict-markers` is enabled
   postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail \
+    substituteInPlace pyproject.toml \
+      --replace-fail \
         '"without_http_proxy",' \
         '"without_http_proxy",  "flaky",'
   '';
 
-  nativeBuildInputs = [ git ];
+  nativeBuildInputs = [
+    gitMinimal
+  ];
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = "1.6.0";
 
   build-system = [
-    hatchling
     hatch-vcs
+    hatchling
   ];
 
   dependencies = [
     annexremote
-    datasalad
     datalad-core
+    datasalad
     humanize
     more-itertools
   ];
@@ -135,6 +148,9 @@ buildPythonPackage {
     "test_tree_with_broken_symlinks"
   ];
 
+  # Tests use ports on localhost
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "datalad_next" ];
 
   meta = {
