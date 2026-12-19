From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wandb: 0.31.3 -> 0.32.0
Date: Sat, 19 Dec 2026 16:10:42 +0000
Message-ID: <604717.patch.230e22d420b8@nixpkgs.nixlore.dev>
In-Reply-To: <604717@nixpkgs.nixlore.dev>
References: <604717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604717/commits/230e22d420b82b3538b293782f7d7fa4bf692b1f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wandb/wandb/compare/v0.31.3...v0.32.0

Changelog: https://github.com/wandb/wandb/blob/v0.32.0/CHANGELOG.md
---
 .../python-modules/wandb/default.nix          | 21 +++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index ee91ca89b686..ad2002311fe8 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -48,6 +48,7 @@
   boto3,
   cloudpickle,
   cwsandbox,
+  fastapi,
   flask,
   google-cloud-artifact-registry,
   google-cloud-compute,
@@ -85,15 +86,16 @@
   torch,
   torchvision,
   tqdm,
+  uvicorn,
 }:
 
 let
-  version = "0.31.3";
+  version = "0.32.0";
   src = fetchFromGitHub {
     owner = "wandb";
     repo = "wandb";
     tag = "v${version}";
-    hash = "sha256-sLdcCfFlMK0zwjPSpZZCeXAw13QRopnkPbVYArnX3cY=";
+    hash = "sha256-zmRjI8row+0VblcRhaa543HMRNyYyheVRk4yJH+BnfI=";
   };
 
   wandb-symon = rustPlatform.buildRustPackage {
@@ -183,6 +185,13 @@ let
           --replace-fail \
             "${libRustParquet}" \
             "${lib.getLib parquet-rust-wrapper}/lib/${libRustParquet}"
+      ''
+      # Relax the patch-level Go requirement to match nixpkgs.
+      + ''
+        substituteInPlace go.mod \
+          --replace-fail \
+            "go 1.27.5" \
+            "go 1.27.4"
       '';
 
     vendorHash = null;
@@ -287,6 +296,7 @@ buildPythonPackage (finalAttrs: {
     boto3
     cloudpickle
     cwsandbox
+    fastapi
     flask
     gitMinimal
     google-cloud-artifact-registry
@@ -325,6 +335,7 @@ buildPythonPackage (finalAttrs: {
     torch
     torchvision
     tqdm
+    uvicorn
     versionCheckHook
     writableTmpDirAsHomeHook
   ];
@@ -407,10 +418,12 @@ buildPythonPackage (finalAttrs: {
     # AssertionError: assert is_available('http://localhost:9400/metrics')
     "test_dcgm"
 
-    # Error in the moviepy package:
-    # TypeError: must be real number, not NoneType
+    # MoviePy 2.2.1: TypeError: must be real number, not NoneType
     "test_video_numpy_mp4"
 
+    # MoviePy 2.2.1 rejects samples at t == clip.duration (upstream pins 1.x)
+    "test_video_webm_with_shorter_audio"
+
     # AssertionError: assert not _IS_INTERNAL_PROCESS
     "test_disabled_can_pickle"
     "test_disabled_context_manager"
