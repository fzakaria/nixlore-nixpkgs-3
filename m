From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpstan: install bash completion
Date: Fri, 01 Jan 2027 10:55:38 +0000
Message-ID: <610107.patch.900052553cd7@nixpkgs.nixlore.dev>
In-Reply-To: <610107@nixpkgs.nixlore.dev>
References: <610107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610107/commits/900052553cd7f3348a77627b450821705a11e9be
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpstan/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ph/phpstan/package.nix b/pkgs/by-name/ph/phpstan/package.nix
index c6ebf7e982e9..3e30bdc83024 100644
--- a/pkgs/by-name/ph/phpstan/package.nix
+++ b/pkgs/by-name/ph/phpstan/package.nix
@@ -5,6 +5,7 @@
   php,
   versionCheckHook,
   makeBinaryWrapper,
+  installShellFiles,
   nix-update-script,
   withTurbo ? true,
 }:
@@ -21,6 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    installShellFiles
     makeBinaryWrapper
   ];
 
@@ -33,6 +35,11 @@ stdenv.mkDerivation (finalAttrs: {
           finalAttrs.passthru.php
         ]
       }
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # PHPStan only supports bash and registers the completion for phpstan.phar
+    installShellCompletion --cmd phpstan \
+      --bash <($out/bin/phpstan completion bash | sed 's/phpstan\.phar/phpstan/g')
   '';
 
   doInstallCheck = true;
