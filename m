From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gokrazy: use generateShellCompletions
Date: Mon, 21 Dec 2026 10:25:58 +0000
Message-ID: <605419.patch.614f061e8ef2@nixpkgs.nixlore.dev>
In-Reply-To: <605419@nixpkgs.nixlore.dev>
References: <605419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605419/commits/614f061e8ef224575abd8fb05d1dd2e8ae019f83
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/go/gokrazy/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/go/gokrazy/package.nix b/pkgs/by-name/go/gokrazy/package.nix
index dcb4a7c83fc3..d5a5891e235d 100644
--- a/pkgs/by-name/go/gokrazy/package.nix
+++ b/pkgs/by-name/go/gokrazy/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  installShellFiles,
+  generateShellCompletions,
   nix-update-script,
 }:
 buildGoModule (finalAttrs: {
@@ -26,17 +26,14 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/gok" ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [ generateShellCompletions ];
+  generateShellCompletionsArgs = [
+    "completion"
+    "{shell}"
+  ];
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
-  postInstall = ''
-    installShellCompletion --cmd gok \
-      --bash <($out/bin/gok completion bash) \
-      --fish <($out/bin/gok completion fish) \
-      --zsh <($out/bin/gok completion zsh)
-  '';
-
   meta = {
     description = "Turn your Go program(s) into an appliance running on the Raspberry Pi 3, Pi 4, Pi 5, Pi Zero 2 W, or amd64 PCs";
     homepage = "https://github.com/gokrazy/gokrazy";
