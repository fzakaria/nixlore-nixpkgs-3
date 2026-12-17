From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] irori-unwrapped: 1.6.5 -> 1.6.7
Date: Thu, 17 Dec 2026 15:12:30 +0000
Message-ID: <603810.patch.559dde7b9c5c@nixpkgs.nixlore.dev>
In-Reply-To: <603810@nixpkgs.nixlore.dev>
References: <603810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603810/commits/559dde7b9c5c41c5949ea6381d662ea116659dcf
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/irori-app/irori/compare/v1.6.5...v1.6.7

Changelog: https://github.com/irori-app/irori/releases/tag/v1.6.7
---
 pkgs/by-name/ir/irori-unwrapped/package.nix | 23 +++++++++++----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ir/irori-unwrapped/package.nix b/pkgs/by-name/ir/irori-unwrapped/package.nix
index d721d5b493f2..46fd773c93c5 100644
--- a/pkgs/by-name/ir/irori-unwrapped/package.nix
+++ b/pkgs/by-name/ir/irori-unwrapped/package.nix
@@ -53,7 +53,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "irori-unwrapped";
-  version = "1.6.5";
+  version = "1.6.7";
 
   __structuredAttrs = true;
 
@@ -61,7 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "irori-app";
     repo = "irori";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W/l3E7ccP+wu7z8Dqo29ZOBHJNAhmR02gImLrLWc6tw=";
+    hash = "sha256-Wf17gerGLBAiXCqMEz9ZpIsNdi3n5X6EP69ShlPfov4=";
   };
 
   nativeBuildInputs = [
@@ -89,7 +89,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  cargoHash = "sha256-TWZwo3cxGHxm1/Fo0/UYWV8VJ6w9UDmqllElyVtcKWo=";
+  cargoHash = "sha256-wTXEgLhdlmVbdCPmBqc38wS0r0Bj10AqBkBOIyPx24M=";
 
   env = {
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
@@ -110,13 +110,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doCheck = !stdenv.hostPlatform.isDarwin;
 
   checkFlags = [
-    "--skip=allocator::tests::linux_mimalloc_disables_thp_without_prctl_thp_disable"
-    "--skip=sync::tests::syncs_with_another_device_through_a_folder"
-    "--skip=aurelia::tests::cli_wrapper_parses_all_json_commands_and_streams_progress"
-    "--skip=aurelia::tests::steam_store_ops_and_automatic_vac_fallback_end_to_end"
-    "--skip=workshop::tests::workshop_adapter_roundtrips_browse_status_subscribe_and_unsubscribe"
-    "--skip=install::update::tests::streaming_update_space_uses_largest_staged_file_not_sum_of_replacements"
-    "--skip=palette::tests::ui::finds_games_by_search_and_follows_the_running_ones"
+    "--skip"
+    "allocator::tests::linux_mimalloc_disables_thp_without_prctl_thp_disable"
+    "--skip"
+    "install::update::tests::streaming_update_space_uses_largest_staged_file_not_sum_of_replacements"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+    "--skip"
+    "emulators::tests::platform_dialog_offers_choose_program_on_retroarch_core_rows_only_while_retroarch_is_missing"
   ];
 
   postInstall =
@@ -209,7 +210,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoTestFlags = [ "--workspace" ] ++ lib.optionals (!withWebLogin) [ "--exclude=irori-sign-in" ];
 
   checkType = "ci";
-  dontUseCargoParallelTests = true;
+  useNextest = true;
   dontWrapGApps = true;
 
   passthru = {
