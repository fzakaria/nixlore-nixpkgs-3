From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/57] phpPackages.psalm: 7.32.0 -> 7.45.2
Date: Sat, 26 Dec 2026 21:42:03 +0000
Message-ID: <607782.patch.fc7dd1598de5@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/fc7dd1598de5e1e746ddd4b428126424899d9e1c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7fcfa45778ec44d59b97ac71515c8b158cdd8c90)
---
 pkgs/development/php-packages/psalm/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/psalm/default.nix b/pkgs/development/php-packages/psalm/default.nix
index 111d20cb6110..29ffc7a57c93 100644
--- a/pkgs/development/php-packages/psalm/default.nix
+++ b/pkgs/development/php-packages/psalm/default.nix
@@ -10,20 +10,20 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "psalm";
-  version = "7.32.0";
+  version = "7.45.2";
 
   src = fetchFromGitHub {
     owner = "vimeo";
     repo = "psalm";
     tag = finalAttrs.version;
-    hash = "sha256-1yq+Bg1oySTRQ3kVAAl4U8bqe2Qu7Zztseyf8r8NTzY=";
+    hash = "sha256-tMIduzVrXUhKAyqjdSrVDBVqdt9+pcKi2lTGF7vgC5k=";
   };
 
   composerLock = runCommand "composer.lock" { } ''
     ${lib.getExe php} -r '$phar = new Phar("${finalAttrs.passthru.psalm-phar}"); $phar->extractTo(".", "composer.lock");'
     cp composer.lock $out
   '';
-  vendorHash = "sha256-eViyvIXkFCH3vZXDKSuWOqa6TKPcFoZfqockuTBw4Lg=";
+  vendorHash = "sha256-HJEgwUYnhZNs2Xp6WDpg54rOUy6bCTbeRc5RNIMRqzs=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -32,7 +32,7 @@ php.buildComposerProject2 (finalAttrs: {
     # The PHAR file is only required to get the `composer.lock` file
     psalm-phar = fetchurl {
       url = "https://github.com/vimeo/psalm/releases/download/${finalAttrs.version}/psalm.phar";
-      hash = "sha256-mxC0KtSwD2vvxynzUVkkB6EHsfT3q12952V0W9Cc80c=";
+      hash = "sha256-bph8Fv5cMgNqKu5l6ukEm4A2hiLlaHvzSz1voRWm08E=";
     };
     updateScript = nix-update-script {
       extraArgs = [
