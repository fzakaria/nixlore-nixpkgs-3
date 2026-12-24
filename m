From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] rea: fix cross-compilation
Date: Thu, 24 Dec 2026 07:07:16 +0000
Message-ID: <606803.patch.5c5798b2db5b@nixpkgs.nixlore.dev>
In-Reply-To: <606803@nixpkgs.nixlore.dev>
References: <606803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606803/commits/5c5798b2db5b650d4c1f6f13d6271feebe92f1c2
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/re/rea/package.nix | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
index dff752de7cae..c035aa891e2e 100644
--- a/pkgs/by-name/re/rea/package.nix
+++ b/pkgs/by-name/re/rea/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildNpmPackage,
   fetchFromGitHub,
   nix-update-script,
@@ -7,6 +8,11 @@
   versionCheckHook,
 }:
 
+let
+  inherit (stdenv) buildPlatform hostPlatform;
+
+  canExecute = buildPlatform.canExecute hostPlatform;
+in
 buildNpmPackage (finalAttrs: {
   pname = "rea";
   version = "7.2.0";
@@ -25,15 +31,30 @@ buildNpmPackage (finalAttrs: {
 
   npmFlags = [ "--ignore-scripts" ];
 
+  # Rolldown runs on the build platform. Select host binaries when pruning
+  # the production dependencies after compilation.
+  npmPruneFlags = lib.optionals (buildPlatform != hostPlatform) (
+    [
+      "--cpu=${hostPlatform.node.arch}"
+      "--os=${hostPlatform.node.platform}"
+    ]
+    ++ lib.optional hostPlatform.isLinux "--libc=${hostPlatform.libc}"
+  );
+
   npmBuildScript = "compile";
 
   postBuild = ''
     npm run artifacts:skills
   '';
 
+  postInstall = lib.optionalString (buildPlatform != hostPlatform) ''
+    # The npm setup hook patches dependency scripts to use the build-time Node.
+    patchShebangs --host --update "$out/lib/node_modules/rea-agents/node_modules"
+  '';
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
-  doInstallCheck = true;
+  doInstallCheck = canExecute;
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
