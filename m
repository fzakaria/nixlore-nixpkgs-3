From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] openfga: skip shell completions when cross compiling
Date: Sat, 17 Oct 2026 06:12:10 +0000
Message-ID: <575139.patch.4073f001353c@nixpkgs.nixlore.dev>
In-Reply-To: <575139@nixpkgs.nixlore.dev>
References: <575139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575139/commits/4073f001353cde7b12df54a84599826731fd5901
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/op/openfga/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
index 9f5b97c6df51..4e9b2e4f0ba9 100644
--- a/pkgs/by-name/op/openfga/package.nix
+++ b/pkgs/by-name/op/openfga/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
@@ -39,13 +40,11 @@ buildGoModule (finalAttrs: {
   # Tests depend on docker
   doCheck = false;
 
-  postInstall = ''
-    completions_dir=$TMPDIR/openfga_completions
-    mkdir $completions_dir
-    $out/bin/openfga completion bash > $completions_dir/openfga.bash
-    $out/bin/openfga completion zsh > $completions_dir/_openfga.zsh
-    $out/bin/openfga completion fish > $completions_dir/openfga.fish
-    installShellCompletion $completions_dir/*
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd openfga \
+      --bash <($out/bin/openfga completion bash) \
+      --fish <($out/bin/openfga completion fish) \
+      --zsh <($out/bin/openfga completion zsh)
   '';
 
   doInstallCheck = true;
