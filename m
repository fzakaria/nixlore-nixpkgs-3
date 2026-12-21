From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tmux-sessionizer: use generateShellCompletions
Date: Mon, 21 Dec 2026 10:25:59 +0000
Message-ID: <605419.patch.1f2cd8d1dfae@nixpkgs.nixlore.dev>
In-Reply-To: <605419@nixpkgs.nixlore.dev>
References: <605419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605419/commits/1f2cd8d1dfaea684beac386686df6de58eeb30a2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/tm/tmux-sessionizer/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/tm/tmux-sessionizer/package.nix b/pkgs/by-name/tm/tmux-sessionizer/package.nix
index fbf09f182422..f54a531feee2 100644
--- a/pkgs/by-name/tm/tmux-sessionizer/package.nix
+++ b/pkgs/by-name/tm/tmux-sessionizer/package.nix
@@ -1,10 +1,9 @@
 {
   fetchFromGitHub,
-  installShellFiles,
+  generateShellCompletions,
   lib,
   pkg-config,
   rustPlatform,
-  stdenv,
   versionCheckHook,
   git,
 }:
@@ -29,20 +28,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    installShellFiles
+    generateShellCompletions
   ];
+  generateShellCompletionsEnv = [ "COMPLETE={shell}" ];
 
   nativeCheckInputs = [
     git
   ];
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd tms \
-      --bash <(COMPLETE=bash $out/bin/tms) \
-      --fish <(COMPLETE=fish $out/bin/tms) \
-      --zsh <(COMPLETE=zsh $out/bin/tms)
-  '';
-
   meta = {
     description = "Fastest way to manage projects as tmux sessions";
     homepage = "https://github.com/jrmoulton/tmux-sessionizer";
