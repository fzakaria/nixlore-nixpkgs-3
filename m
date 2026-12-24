From: "Mykhailo Nikiforov" <mn@palkoi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tabularis: 0.30.0 -> 0.38.0
Date: Thu, 24 Dec 2026 16:54:42 +0000
Message-ID: <606974.patch.486aa9fa40b5@nixpkgs.nixlore.dev>
In-Reply-To: <606974@nixpkgs.nixlore.dev>
References: <606974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606974/commits/486aa9fa40b53268df442611606ff9e7e9f7f95b
X-GitHub-Login: palkx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/TabularisDB/tabularis/blob/v0.38.0/CHANGELOG.md
Assisted-by: OpenAI Codex (gpt-6.2-sol), T3 Code
---
 doc/release-notes/rl-2705.section.md  |  4 ++++
 pkgs/by-name/ta/tabularis/package.nix | 28 +++++++++++++++------------
 2 files changed, 20 insertions(+), 12 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 2f1cfcc0217f..744f7d2d171c 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -17,6 +17,10 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `tabularis` 0.38.0 uses the [PostgreSQL plugin](https://tabularis.dev/wiki/connections#postgresql-driver-migration) in place of its built-in PostgreSQL driver.
+  Tabularis migrates saved connections once the plugin is available. The automatic download requires access to the plugin registry.
+  On NixOS, enable `programs.nix-ld` to run the Linux plugin distributed by the registry.
+
 - `nvtopPackages` has been replaced by a single `nvtop` package that supports all GPU families.
   `nvtopPackages.full` and the per-family variants are now deprecated aliases of `nvtop`.
   Use `nvtop.override` to disable the GPU families you don't need, for example `nvtop.override { nvidia = false; }`.
diff --git a/pkgs/by-name/ta/tabularis/package.nix b/pkgs/by-name/ta/tabularis/package.nix
index 1626d9c0582d..32033d4a1bd9 100644
--- a/pkgs/by-name/ta/tabularis/package.nix
+++ b/pkgs/by-name/ta/tabularis/package.nix
@@ -15,6 +15,9 @@
   sqlite,
   zstd,
   cacert,
+  gitMinimal,
+  python3,
+  procps,
   nix-update-script,
 }:
 let
@@ -22,31 +25,33 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tabularis";
-  version = "0.30.0";
+  version = "0.38.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "TabularisDB";
     repo = "tabularis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KV/u7H56bqyN49lmhL9iz3H3IUCQdtg4NpcxgBg+mso=";
+    hash = "sha256-+znFZey1el3n+mCllDengWdFe7Gr4oP24jx+1kW1eQA=";
   };
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-WpcQ2Tli9T7+per1xrWQkUCGSrUaNA8Fu4HUmAgaEJM=";
+  cargoHash = "sha256-6Vr29GYFaNLTHyBCOB8EeIa2j0jjths6cQGwmPML4nU=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-kucuLDfHJ1ckEyYRPWXNBb9Vj6KmDhnOsdv+dU2VkFU=";
+    hash = "sha256-GDQoE1tDVLoP3GzO0mmLvb6TvjKyIPUw4LwNduBPVys=";
   };
 
   postPatch = ''
     substituteInPlace src-tauri/tauri.conf.json \
       --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false'
+    substituteInPlace src-tauri/src/application/linked_folder_git.rs \
+      --replace-fail 'Command::new("git")' 'Command::new("${lib.getExe gitMinimal}")'
   '';
 
   nativeBuildInputs = [
@@ -69,18 +74,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  nativeCheckInputs = [ cacert ];
+  nativeCheckInputs = [
+    cacert
+    gitMinimal
+    python3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ procps ];
 
   # Fails in sandbox
   checkFlags = map (x: "--skip=${x}") [
     "plugins::compat::tests::json_suffix_url_takes_legacy_path"
-    "plugins::connection_metadata::tests::concurrent_discovery_is_shared_and_reconnect_refreshes"
-    "plugins::connection_metadata::tests::only_remote_method_not_found_falls_back"
-    "plugins::connection_metadata::tests::rpc_snapshots_isolate_types_dialect_and_sql_fallbacks"
-    "plugins::connection_metadata::tests::static_plugin_receives_no_discovery_rpc"
     "plugins::driver::startup_tests::registering_an_unresponsive_plugin_does_not_wait_for_handshake"
-    "pool_manager_tests::postgres_tls_connector_tests::test_tls_connector_accepts_every_produced_ssl_mode"
-    "pool_manager_tests::postgres_tls_connector_tests::test_tls_connector_verify_full"
     "ssm_tunnel::tests::extend_path_tests::an_empty_inherited_path_still_gains_the_well_known_directories"
     "ssm_tunnel::tests::extend_path_tests::appends_well_known_directories_after_the_inherited_ones"
     "theme_packages::tests::author_journeys::author_generated_archives_use_read_only_discovery_and_exact_tracked_registry_updates"
@@ -100,7 +104,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Lightweight, developer-focused database management tool, built with Tauri and React";
     homepage = "http://tabularis.dev";
     changelog = "https://github.com/TabularisDB/tabularis/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
+    license = lib.licenses.asl20;
     inherit (cargo-tauri.hook.meta) platforms;
     maintainers = with lib.maintainers; [ nartsiss ];
     mainProgram = "tabularis";
