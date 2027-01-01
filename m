From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpactor: add fish and zsh completions
Date: Fri, 01 Jan 2027 11:24:46 +0000
Message-ID: <610111.patch.edb197f7fe12@nixpkgs.nixlore.dev>
In-Reply-To: <610111@nixpkgs.nixlore.dev>
References: <610111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610111/commits/edb197f7fe12ab910e33ea143c34e427ac78c556
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpactor/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ph/phpactor/package.nix b/pkgs/by-name/ph/phpactor/package.nix
index e27855cc2635..1026b947432a 100644
--- a/pkgs/by-name/ph/phpactor/package.nix
+++ b/pkgs/by-name/ph/phpactor/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   installShellFiles,
   php,
@@ -20,9 +21,11 @@ php.buildComposerProject2 (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  postInstall = ''
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd phpactor \
-    --bash <(php $out/bin/phpactor completion bash)
+      --bash <(php $out/bin/phpactor completion bash) \
+      --fish <(php $out/bin/phpactor completion fish) \
+      --zsh <(php $out/bin/phpactor completion zsh)
   '';
 
   doInstallCheck = true;
