From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.datalad-next: cleanup, fix on darwin
Date: Wed, 30 Dec 2026 00:56:33 +0000
Message-ID: <609227.patch.ba8f21771b29@nixpkgs.nixlore.dev>
In-Reply-To: <609227@nixpkgs.nixlore.dev>
References: <609227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609227/commits/ba8f21771b293e14f3f48824c17db7342ca591be
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230005633.vcFlabaXox14Cxxfv2gFoYSo5wWyrBNNXvBANs61obg@z>

---
 .../python-modules/datalad-next/default.nix   | 55 ++++++++++++++-----
 1 file changed, 40 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
index aa66b2447cd7..2f643033068b 100644
--- a/pkgs/development/python-modules/datalad-next/default.nix
+++ b/pkgs/development/python-modules/datalad-next/default.nix
@@ -1,26 +1,37 @@
 {
   lib,
-  annexremote,
+  stdenv,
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
@@ -35,26 +46,29 @@ buildPythonPackage {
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
@@ -133,8 +147,19 @@ buildPythonPackage {
   ++ lib.optionals (pythonAtLeast "3.13") [
     # RuntimeError
     "test_tree_with_broken_symlinks"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # /etc/passwd is unreadable and /etc/shells is absent in the Darwin sandbox
+    "test_download_local_bash"
+    "test_upload_local_bash"
+    "test_upload_local_bash_error"
+    "test_download_length_error"
+    "test_download_error"
   ];
 
+  # Tests use ports on localhost
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "datalad_next" ];
 
   meta = {
