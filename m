From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpstan: install bash completion
Date: Sat, 02 Jan 2027 13:24:08 +0000
Message-ID: <610555.patch.6c84c36dbef6@nixpkgs.nixlore.dev>
In-Reply-To: <610555@nixpkgs.nixlore.dev>
References: <610555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610555/commits/6c84c36dbef68ef49a8b894cad98d3ac2a60abd8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 28b017552a08c2f760e260beabe945bbec0b86ed)
---
 pkgs/by-name/ph/phpstan/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ph/phpstan/package.nix b/pkgs/by-name/ph/phpstan/package.nix
index 14853f63d409..90beeb1a7a2c 100644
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
