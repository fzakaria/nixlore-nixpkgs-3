From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arbitre: 3.2.0 -> 3.3.0
Date: Fri, 01 Jan 2027 22:39:09 +0000
Message-ID: <610333.patch.db6c49671613@nixpkgs.nixlore.dev>
In-Reply-To: <610333@nixpkgs.nixlore.dev>
References: <610333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610333/commits/db6c49671613a39897110f1a62ff01b4cfc0aca9
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini Helium)
---
 pkgs/by-name/ar/arbitre/package.nix | 23 +++++------------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ar/arbitre/package.nix b/pkgs/by-name/ar/arbitre/package.nix
index a83f75d6e949..f05ceaec6f97 100644
--- a/pkgs/by-name/ar/arbitre/package.nix
+++ b/pkgs/by-name/ar/arbitre/package.nix
@@ -7,9 +7,8 @@
   pkg-config,
   aws-lc,
   cacert,
-  coreutils,
   gitMinimal,
-  nodejs_24,
+  nodejs,
   writableTmpDirAsHomeHook,
   versionCheckHook,
   nix-update-script,
@@ -17,17 +16,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "arbitre";
-  version = "3.2.0";
+  version = "3.3.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "arbitre";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ub8JLkw7vcxTZ/DPKiA+nrFB3g7PQeaGWOVy+tTbWcM=";
+    hash = "sha256-1GqxWjevc3SX1Dr7JAmS9GJEprCJk/mYVao+mcYlE2g=";
   };
 
-  cargoHash = "sha256-WcpYuNxxDaFYPwqP5mx+trG6RzlDjy7FBavs74shQiY=";
+  cargoHash = "sha256-WxCOQvV0anA8EO0cZtNrg3qqu1BMHtRa+z+ZKRJf0XI=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -38,12 +37,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     aws-lc
   ];
 
-  postPatch = ''
-    # Command::new("sleep").env_clear() clears PATH, so lookup fails outside FHS
-    substituteInPlace crates/arbitre-runner/tests/sandbox_escape/linux.rs \
-      --replace-fail 'Command::new("sleep")' 'Command::new("${lib.getExe' coreutils "sleep"}")'
-  '';
-
   cargoBuildFlags = [ "--package=arbitre" ];
 
   cargoTestFlags = [
@@ -52,11 +45,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--exclude=xtask"
   ];
 
-  # containers tests assert plain-text output without ANSI color escapes
-  preCheck = ''
-    export NO_COLOR=1
-  '';
-
   checkFlags = [
     # Needs network access to fetch jdx/workflows
     "--skip=own_workflows_plan_and_dry_run"
@@ -67,8 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeCheckInputs = [
     cacert
     gitMinimal
-    # node_action_pre_post_state requires Node.js 24 (`using: node24`)
-    nodejs_24
+    nodejs
     writableTmpDirAsHomeHook
   ];
 
