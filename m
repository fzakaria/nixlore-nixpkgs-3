From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python3Packages.lerobot: 0.7.0 -> 0.7.1
Date: Thu, 05 Nov 2026 21:30:33 +0000
Message-ID: <583792.patch.4690194af88f@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/4690194af88ff84a0bf4906feb2a6534c3048942
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/lerobot/compare/v0.7.0...v0.7.1

Changelog: https://github.com/huggingface/lerobot/releases/tag/v0.7.1
---
 .../python-modules/lerobot/default.nix        | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/lerobot/default.nix b/pkgs/development/python-modules/lerobot/default.nix
index f5925c247703..c2a08d59291e 100644
--- a/pkgs/development/python-modules/lerobot/default.nix
+++ b/pkgs/development/python-modules/lerobot/default.nix
@@ -36,14 +36,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lerobot";
-  version = "0.7.0";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "lerobot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2NUijbKINcC1p+lSnLHMiKYl+0DZKxFHX5vFr25vlS4=";
+    hash = "sha256-C2PFbB+doULt56ZqXSMYoy+cQjEvpCwSGMtpLsXSU18=";
   };
 
   patches = [
@@ -58,10 +58,6 @@ buildPythonPackage (finalAttrs: {
   ];
   dontUseCmakeConfigure = true;
 
-  pythonRelaxDeps = [
-    "cmake"
-    "numpy"
-  ];
   dependencies = [
     cmake
     draccus
@@ -104,7 +100,12 @@ buildPythonPackage (finalAttrs: {
     "test_make_env_from_hub_with_trust"
     "test_policy_defaults"
     "test_save_and_load_pretrained"
+    "test_save_pretrained_sharded_artifact"
     "test_save_pretrained_single_file_artifact"
+    "test_sharded_load_gives_the_policy_hook_the_whole_checkpoint_once"
+    "test_sharded_load_keeps_the_hook_strictness_for_shape_mismatches"
+    "test_sharded_load_satisfies_a_hook_that_checks_completeness"
+    "test_sharded_load_without_a_hook_streams_the_shards"
 
     # Hang indefinitely
     "test_aggregate_datasets"
@@ -124,6 +125,9 @@ buildPythonPackage (finalAttrs: {
     "test_reencode_video"
     "test_reencode_video_trim_window"
     "test_returns_all_stream_fields"
+    # PyAV cannot open the generated .ffconcat manifest for the encoded_videos
+    # fixtures: [Errno 1094995529] Invalid data found when processing input
+    "test_special_characters_in_paths"
     "test_stream_copy_declines_open_gop_keyframes"
     "test_stream_derived_keys_take_precedence_over_config"
     "test_three_clips_frame_count"
@@ -144,13 +148,14 @@ buildPythonPackage (finalAttrs: {
 
     # RuntimeError: --docker=true builds simulator images from a LeRobot source checkout
     "test_docker_launch_builds_a_local_envhub_directory"
+    "test_docker_launch_builds_the_repository_image_first"
     "test_docker_launch_selects_backend_from_overridden_config"
     "test_docker_launch_serves_an_envhub_repository"
 
     # RuntimeError: OpenCVCamera(/build/source/tests/artifacts/cameras/image_480x270.png) read failed
     "test_async_read"
     "test_color_mode_conversion"
-    "test_fourcc_with_camer"
+    "test_fourcc_with_camera"
     "test_read"
     "test_rotation"
   ]
