From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages.composer: fix bash completion
Date: Fri, 01 Jan 2027 11:03:19 +0000
Message-ID: <610108.patch.78a197baac73@nixpkgs.nixlore.dev>
In-Reply-To: <610108@nixpkgs.nixlore.dev>
References: <610108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610108/commits/78a197baac73c38614b91654fcd592b80a13ad00
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/php/pkgs/composer-phar.nix      | 3 ++-
 pkgs/development/php-packages/composer/default.nix | 7 +++++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/php/pkgs/composer-phar.nix b/pkgs/build-support/php/pkgs/composer-phar.nix
index 82dcdeaf535d..bd6e0af17844 100644
--- a/pkgs/build-support/php/pkgs/composer-phar.nix
+++ b/pkgs/build-support/php/pkgs/composer-phar.nix
@@ -52,8 +52,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # The completion is registered for composer.phar instead of composer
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
