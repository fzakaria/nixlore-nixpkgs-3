From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages.composer: fix bash completion
Date: Sat, 02 Jan 2027 13:24:12 +0000
Message-ID: <610556.patch.113d7e741562@nixpkgs.nixlore.dev>
In-Reply-To: <610556@nixpkgs.nixlore.dev>
References: <610556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610556/commits/113d7e7415629167d1b5674229e94ec9c62e6c1e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c585c52b5e6ae9246c69ce9eea504359d782ac1f)
---
 pkgs/build-support/php/pkgs/composer-phar.nix      | 2 +-
 pkgs/development/php-packages/composer/default.nix | 7 +++++++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/php/pkgs/composer-phar.nix b/pkgs/build-support/php/pkgs/composer-phar.nix
index 82dcdeaf535d..5be98dff4789 100644
--- a/pkgs/build-support/php/pkgs/composer-phar.nix
+++ b/pkgs/build-support/php/pkgs/composer-phar.nix
@@ -53,7 +53,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd composer \
-      --bash <($out/bin/composer completion bash)
+      --bash <($out/bin/composer completion bash | sed 's/composer\.phar/composer/g')
   '';
 
   meta = {
diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
index 3f225472f0d7..f8ecd0752c1b 100644
--- a/pkgs/development/php-packages/composer/default.nix
+++ b/pkgs/development/php-packages/composer/default.nix
@@ -1,9 +1,11 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   callPackage,
   php,
   makeBinaryWrapper,
+  installShellFiles,
   _7zz,
   curl,
   gitMinimal,
@@ -24,6 +26,7 @@ php.buildComposerProject2 (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    installShellFiles
     makeBinaryWrapper
   ];
 
@@ -47,6 +50,10 @@ php.buildComposerProject2 (finalAttrs: {
           xz
         ]
       }
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd composer \
+      --bash <(php $out/share/php/composer/bin/composer completion bash)
   '';
 
   doInstallCheck = true;
