From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] python3Packages.lerobot: 0.7.0 -> 0.7.1
Date: Fri, 25 Dec 2026 17:39:14 +0000
Message-ID: <607317.patch.6726a67f6858@nixpkgs.nixlore.dev>
In-Reply-To: <607317@nixpkgs.nixlore.dev>
References: <607317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607317/commits/6726a67f6858fbe9c59f4a55b39cb71b5517bd58
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225173914.BlZM33hO3Y33EmHFda8SoeMZsyVbYpzWOb-ll7ZQKWA@z>

Diff: https://github.com/huggingface/lerobot/compare/v0.7.0...v0.7.1

Changelog: https://github.com/huggingface/lerobot/releases/tag/v0.7.1

Assisted-by: OpenCode (mistral-5-flash)
---
 .../python-modules/lerobot/default.nix          | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/lerobot/default.nix b/pkgs/development/python-modules/lerobot/default.nix
index f5925c247703..5babcfd290f5 100644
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
@@ -144,6 +148,7 @@ buildPythonPackage (finalAttrs: {
 
     # RuntimeError: --docker=true builds simulator images from a LeRobot source checkout
     "test_docker_launch_builds_a_local_envhub_directory"
+    "test_docker_launch_builds_the_repository_image_first"
     "test_docker_launch_selects_backend_from_overridden_config"
     "test_docker_launch_serves_an_envhub_repository"
 
