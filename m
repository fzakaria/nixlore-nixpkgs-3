From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] python3Packages.kernels: 0.17.2 -> 0.19.3
Date: Fri, 25 Dec 2026 17:39:05 +0000
Message-ID: <607317.patch.38137738d20d@nixpkgs.nixlore.dev>
In-Reply-To: <607317@nixpkgs.nixlore.dev>
References: <607317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607317/commits/38137738d20d692e4d7249794f0acd1f98669541
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225173905.a1gKepQjlyPW0_bChBfzDp3JVmHO1X3foiYeunRBoCg@z>

Diff: https://github.com/huggingface/kernels/compare/v0.17.2...v0.19.3

Changelog: https://github.com/huggingface/kernels/releases/tag/v0.19.3

Assisted-by: OpenCode (mistral-5-flash)
---
 .../python-modules/kernels/default.nix        | 25 +++++++++++++------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/kernels/default.nix b/pkgs/development/python-modules/kernels/default.nix
index d361b502d8d2..36d8835c33b0 100644
--- a/pkgs/development/python-modules/kernels/default.nix
+++ b/pkgs/development/python-modules/kernels/default.nix
@@ -2,15 +2,19 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pkg-config,
   rustPlatform,
+  aws-lc,
 
   # dependencies
   huggingface-hub,
   packaging,
   pyyaml,
-  sigstore,
   tomlkit,
 
+  # optional-dependencies
+  sigstore,
+
   # tests
   addBinToPathHook,
   apache-tvm-ffi,
@@ -23,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kernels";
-  version = "0.17.2";
+  version = "0.19.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "kernels";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tFWUlPbk+UCJSX/FmIsqLdCP3q/WofItwPs0q7KdJbM=";
+    hash = "sha256-gIRnq2hT0tBBJcuhiKJmnB8a1yxiEXaQQLvyl0m7nwg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/kernels";
@@ -44,7 +48,7 @@ buildPythonPackage (finalAttrs: {
       sourceRoot
       cargoRoot
       ;
-    hash = "sha256-TqMyo4/QRioIDwfHhS+r5SnjIOV2rKu2yL7YDgK4BUY=";
+    hash = "sha256-PzdAs5p9gnD8Sd2npCehdkSrV1tSlrlck72zFedQTTU=";
   };
 
   env = {
@@ -52,18 +56,26 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    pkg-config
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
   ];
 
+  buildInputs = [
+    aws-lc
+  ];
+
   dependencies = [
     huggingface-hub
     packaging
     pyyaml
-    sigstore
     tomlkit
   ];
 
+  optional-dependencies = {
+    sigstore = [ sigstore ];
+  };
+
   pythonImportsCheck = [ "kernels" ];
 
   nativeCheckInputs = [
@@ -73,6 +85,7 @@ buildPythonPackage (finalAttrs: {
     mktestdocs
     pytest-benchmark
     pytestCheckHook
+    sigstore
     torch
     writableTmpDirAsHomeHook
   ];
@@ -107,9 +120,7 @@ buildPythonPackage (finalAttrs: {
     "test_hub_resolver_no_matching_variant"
     "test_hub_resolver_resolves_remote_kernel"
     "test_hub_resolver_resolves_revision_to_commit"
-    "test_hub_resolver_revision_passthrough"
     "test_illegal_dep"
-    "test_info_hub"
     "test_install_kernel_offline_avoids_network"
     "test_install_kernel_offline_with_revision"
     "test_install_kernel_offline_with_version"
