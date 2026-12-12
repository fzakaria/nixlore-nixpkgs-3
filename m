From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] rea: 7.1.0 -> 7.2.0
Date: Sat, 12 Dec 2026 20:05:20 +0000
Message-ID: <601512.patch.553aaf02feec@nixpkgs.nixlore.dev>
In-Reply-To: <601512@nixpkgs.nixlore.dev>
References: <601512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601512/commits/553aaf02feec4902bca3f7d009f71a930ca4d5cc
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212200520.jA58btS10jjVSPE6L3V-ZzMGFLeY0p4X5YsSayWJwsE@z>

https://github.com/morluto/rea/releases/tag/rea-agents-7.2.0

Assisted-by: Codex (gpt-6.2-sol)
---
 doc/release-notes/rl-2705.section.md |  2 ++
 pkgs/by-name/re/rea/package.nix      | 35 +++++++++++-----------------
 2 files changed, 16 insertions(+), 21 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0325004f6add..3d42d9b9c503 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -30,6 +30,8 @@
 
 - `rauthy` has been updated from 0.37 to 0.38, which contains breaking changes. See the [upstream changelog](https://github.com/sebadob/rauthy/releases/tag/v0.38.0) for more details.
 
+- `rea` has been updated from 7.1.0 to 7.2.0. The `--filter-output` option now requires decimal slice bounds, and several tools return different result schemas. See the [upstream release notes](https://github.com/morluto/rea/releases/tag/rea-agents-7.2.0) for migration details.
+
 - `secretive` has been updated from 3.0.4 to 4.0.0, which requires macOS 15 or later. See the [upstream release notes](https://github.com/maxgoedjen/secretive/releases/tag/v4.0.0).
 
 - The `velero` 1.19.0 server skips existing Restic backups during sync and can no longer restore them.
diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
index e960ce2c01b0..dff752de7cae 100644
--- a/pkgs/by-name/re/rea/package.nix
+++ b/pkgs/by-name/re/rea/package.nix
@@ -2,13 +2,14 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  nix-update-script,
   nodejs,
   versionCheckHook,
 }:
 
 buildNpmPackage (finalAttrs: {
   pname = "rea";
-  version = "7.1.0";
+  version = "7.2.0";
 
   __structuredAttrs = true;
 
@@ -16,43 +17,35 @@ buildNpmPackage (finalAttrs: {
     owner = "morluto";
     repo = "rea";
     tag = "rea-agents-${finalAttrs.version}";
-    hash = "sha256-z2vRwBQ5mYwGiCGNWqPXWOKd2KtoQuRBqfk5CVEopaU=";
+    hash = "sha256-nwvTyF9j/Hpo4H+F8xwiWxJoEsqwXTzWeMs17fr4VmU=";
   };
 
-  npmDepsHash = "sha256-j/9FPLiyrpq2ztrVIsyx3rjGds2c/hygSYfLvmSiyoY=";
+  inherit nodejs;
+  npmDepsHash = "sha256-XxeR0aO5B4ADtqOnBKIIGjxDKYliR6fbGDpkKAUGqTs=";
 
   npmFlags = [ "--ignore-scripts" ];
 
-  postPatch = ''
-    substituteInPlace package.json \
-      --replace-fail '"node": "^22.23.4 || ^24.22.1 || >=26.12.1"' '"node": "^22.23.4 || ^24.21.0 || >=26.12.1"' \
-      --replace-fail '"prepack": "node scripts/prepack.mjs"' '"prepack": "true"' \
-      --replace-fail '"prepare": "node scripts/prepare.mjs"' '"prepare": "true"'
-
-    substituteInPlace src/domain/runtimeVersion.ts \
-      --replace-fail '"^22.23.4 || ^24.22.1 || >=26.12.1"' '"^22.23.4 || ^24.21.0 || >=26.12.1"'
-
-    substituteInPlace scripts/run-typescript.mjs \
-      --replace-fail '? "tsrs"' '? "typescript"'
-  '';
-
   npmBuildScript = "compile";
 
   postBuild = ''
     npm run artifacts:skills
   '';
 
-  npmPackFlags = [ "--ignore-scripts" ];
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^rea-agents-([0-9]+\\.[0-9]+\\.[0-9]+)$"
+    ];
+  };
+
   meta = {
     description = "Reverse engineer anything from the terminal or agent with one CLI and MCP server";
     homepage = "https://github.com/morluto/rea";
+    changelog = "https://github.com/morluto/rea/releases/tag/rea-agents-${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ johnrtitor ];
     mainProgram = "rea";
