From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] rea: install shell completions
Date: Thu, 24 Dec 2026 07:07:22 +0000
Message-ID: <606803.patch.7c32f01ca1df@nixpkgs.nixlore.dev>
In-Reply-To: <606803@nixpkgs.nixlore.dev>
References: <606803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606803/commits/7c32f01ca1dfa3b328b8e2be8465649708bb21bb
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/re/rea/package.nix    | 11 +++++++++--
 pkgs/by-name/re/rea/smoke-test.mjs | 10 +++++++++-
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
index bcacec7a21c6..c3a4bda9392f 100644
--- a/pkgs/by-name/re/rea/package.nix
+++ b/pkgs/by-name/re/rea/package.nix
@@ -5,6 +5,7 @@
   callPackage,
   fetchFromGitHub,
   installAgentSkills,
+  installShellFiles,
   nix-update-script,
   nodejs,
   procps,
@@ -71,7 +72,7 @@ buildNpmPackage (finalAttrs: {
     node scripts/generate-skill-metadata.mjs --check
   '';
 
-  nativeBuildInputs = [ installAgentSkills ];
+  nativeBuildInputs = [ installAgentSkills ] ++ lib.optional canExecute installShellFiles;
 
   # Install only the generated release skill.
   dontInstallAgentSkills = true;
@@ -129,7 +130,13 @@ buildNpmPackage (finalAttrs: {
       install -m755 ${helpers}/bin/rea-process-token-reader "$packageRoot/bridge/process/"
       install -m755 ${helpers}/bin/rea-native-ui "$packageRoot/bridge/native/"
     ''
-  );
+  )
+  + lib.optionalString canExecute ''
+    "$out/bin/rea" completions bash > rea.bash
+    "$out/bin/rea" completions fish > rea.fish
+    "$out/bin/rea" completions zsh > rea.zsh
+    installShellCompletion rea.{bash,fish,zsh}
+  '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
diff --git a/pkgs/by-name/re/rea/smoke-test.mjs b/pkgs/by-name/re/rea/smoke-test.mjs
index 8653d11cdf9d..3c377f1be2d0 100644
--- a/pkgs/by-name/re/rea/smoke-test.mjs
+++ b/pkgs/by-name/re/rea/smoke-test.mjs
@@ -1,6 +1,6 @@
 import assert from "node:assert/strict";
 import { spawnSync } from "node:child_process";
-import { accessSync, constants, realpathSync, writeFileSync } from "node:fs";
+import { accessSync, constants, realpathSync, statSync, writeFileSync } from "node:fs";
 import { createRequire } from "node:module";
 import { join } from "node:path";
 
@@ -65,6 +65,14 @@ if (process.platform === "darwin") {
 for (const name of ["rea", "rea-agents"])
   assert.equal(run(join(output, "bin", name), ["--version"]).trim(), version);
 
+for (const completion of [
+  "share/bash-completion/completions/rea.bash",
+  "share/fish/vendor_completions.d/rea.fish",
+  "share/zsh/site-functions/_rea",
+]) {
+  assert.ok(statSync(join(output, completion)).size > 0, completion);
+}
+
 const { Client } = requireFromRea("@modelcontextprotocol/client");
 const { StdioClientTransport } = requireFromRea("@modelcontextprotocol/client/stdio");
 const client = new Client({ name: "nixpkgs-smoke", version: "1" });
