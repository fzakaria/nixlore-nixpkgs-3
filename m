From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpstan: install bash completion
Date: Fri, 01 Jan 2027 10:55:38 +0000
Message-ID: <610107.patch.28b017552a08@nixpkgs.nixlore.dev>
In-Reply-To: <610107@nixpkgs.nixlore.dev>
References: <610107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610107/commits/28b017552a08c2f760e260beabe945bbec0b86ed
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpstan/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ph/phpstan/package.nix b/pkgs/by-name/ph/phpstan/package.nix
index c6ebf7e982e9..0961b2a35ce0 100644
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
 
@@ -33,6 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
           finalAttrs.passthru.php
         ]
       }
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd phpstan \
+      --bash <($out/bin/phpstan completion bash | sed 's/phpstan\.phar/phpstan/g')
   '';
 
   doInstallCheck = true;
