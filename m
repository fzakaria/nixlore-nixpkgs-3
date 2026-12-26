From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arbitre: 3.1.0 -> 3.2.0
Date: Sat, 26 Dec 2026 18:19:47 +0000
Message-ID: <607721.patch.efeabf195d9b@nixpkgs.nixlore.dev>
In-Reply-To: <607721@nixpkgs.nixlore.dev>
References: <607721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607721/commits/efeabf195d9b212cbf95f2c272955217bc87e05f
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini Helium)
---
 pkgs/by-name/ar/arbitre/package.nix | 26 +++++++++++---------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ar/arbitre/package.nix b/pkgs/by-name/ar/arbitre/package.nix
index 547e1381d9bb..a83f75d6e949 100644
--- a/pkgs/by-name/ar/arbitre/package.nix
+++ b/pkgs/by-name/ar/arbitre/package.nix
@@ -7,8 +7,9 @@
   pkg-config,
   aws-lc,
   cacert,
+  coreutils,
   gitMinimal,
-  nodejs,
+  nodejs_24,
   writableTmpDirAsHomeHook,
   versionCheckHook,
   nix-update-script,
@@ -16,17 +17,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "arbitre";
-  version = "3.1.0";
+  version = "3.2.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "arbitre";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v6kC1LjasvsMu6r2qyJrMW+Tu7pcJFD/37kKa+9OzIM=";
+    hash = "sha256-Ub8JLkw7vcxTZ/DPKiA+nrFB3g7PQeaGWOVy+tTbWcM=";
   };
 
-  cargoHash = "sha256-XGywepkN3/KadbgtJvPJtHHe4sgOxEH7V/46cbZeLNY=";
+  cargoHash = "sha256-WcpYuNxxDaFYPwqP5mx+trG6RzlDjy7FBavs74shQiY=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -38,10 +39,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postPatch = ''
-    # Nested Landlock/seatbelt sandbox tests cannot run inside the Nix sandbox
-    rm -rf crates/arbitre-runner/tests/sandbox_escape
-    substituteInPlace crates/arbitre-runner/Cargo.toml \
-      --replace-fail $'[[test]]\nname = "sandbox_escape"\nharness = false' ""
+    # Command::new("sleep").env_clear() clears PATH, so lookup fails outside FHS
+    substituteInPlace crates/arbitre-runner/tests/sandbox_escape/linux.rs \
+      --replace-fail 'Command::new("sleep")' 'Command::new("${lib.getExe' coreutils "sleep"}")'
   '';
 
   cargoBuildFlags = [ "--package=arbitre" ];
@@ -52,7 +52,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--exclude=xtask"
   ];
 
-  # bg::tests::a_panicking_background_step_fails_the_job asserts plain-text summary output
+  # containers tests assert plain-text output without ANSI color escapes
   preCheck = ''
     export NO_COLOR=1
   '';
@@ -60,11 +60,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   checkFlags = [
     # Needs network access to fetch jdx/workflows
     "--skip=own_workflows_plan_and_dry_run"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # macOS sandbox returns EPERM on lstat of sibling test paths
-    "--skip=shims::tests::resolve_inside_refuses_links_out"
-    "--skip=shims::tests::upload_files_skips_links_hidden_and_excluded"
   ];
 
   __darwinAllowLocalNetworking = true;
@@ -72,7 +67,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeCheckInputs = [
     cacert
     gitMinimal
-    nodejs
+    # node_action_pre_post_state requires Node.js 24 (`using: node24`)
+    nodejs_24
     writableTmpDirAsHomeHook
   ];
 
