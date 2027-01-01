From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages.psalm: 7.45.2 -> 7.62.0
Date: Fri, 01 Jan 2027 17:20:23 +0000
Message-ID: <610228.patch.059d57a918cd@nixpkgs.nixlore.dev>
In-Reply-To: <610228@nixpkgs.nixlore.dev>
References: <610228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610228/commits/059d57a918cdfad37e0a6f138e3e420f3e8e984f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/psalm/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/psalm/default.nix b/pkgs/development/php-packages/psalm/default.nix
index 29ffc7a57c93..4921e3f72102 100644
--- a/pkgs/development/php-packages/psalm/default.nix
+++ b/pkgs/development/php-packages/psalm/default.nix
@@ -10,20 +10,20 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "psalm";
-  version = "7.45.2";
+  version = "7.62.0";
 
   src = fetchFromGitHub {
     owner = "vimeo";
     repo = "psalm";
     tag = finalAttrs.version;
-    hash = "sha256-tMIduzVrXUhKAyqjdSrVDBVqdt9+pcKi2lTGF7vgC5k=";
+    hash = "sha256-dHaCCscpX2A3NYbReI7STjew0n8juAVqf1n5zjHZD14=";
   };
 
   composerLock = runCommand "composer.lock" { } ''
     ${lib.getExe php} -r '$phar = new Phar("${finalAttrs.passthru.psalm-phar}"); $phar->extractTo(".", "composer.lock");'
     cp composer.lock $out
   '';
-  vendorHash = "sha256-HJEgwUYnhZNs2Xp6WDpg54rOUy6bCTbeRc5RNIMRqzs=";
+  vendorHash = "sha256-bQHWH1uPYwopg+Yg/kYdiYLWX3Do1Taj9IDGKkBBiBY=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -32,7 +32,7 @@ php.buildComposerProject2 (finalAttrs: {
     # The PHAR file is only required to get the `composer.lock` file
     psalm-phar = fetchurl {
       url = "https://github.com/vimeo/psalm/releases/download/${finalAttrs.version}/psalm.phar";
-      hash = "sha256-bph8Fv5cMgNqKu5l6ukEm4A2hiLlaHvzSz1voRWm08E=";
+      hash = "sha256-Tf4pDhMWKbn0jqaEreby+6gFfBLlTCYitQgEn7cylz4=";
     };
     updateScript = nix-update-script {
       extraArgs = [
