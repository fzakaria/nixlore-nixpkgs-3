From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "nixos/phpfpm: Remove usage of undefined variable fpmCfg"
Date: Sat, 29 Jun 2019 20:19:04 +0000
Message-ID: <63931.patch.4b98e262a040@nixpkgs.nixlore.dev>
In-Reply-To: <63931@nixpkgs.nixlore.dev>
References: <63931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63931/commits/4b98e262a040f69197ad43cd4ec7f9106bf6495d
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 54645ce43a1cd2ecde5f1b6d035366b0311117cf.
---
 nixos/modules/services/web-servers/phpfpm/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index 5c650210f9f9..e424080ab1f7 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -65,8 +65,8 @@ in {
 
             phpPackage = mkOption {
               type = types.package;
-              default = pkgs.php;
-              defaultText = "pkgs.php";
+              default = fpmCfg.phpPackage;
+              defaultText = "config.services.phpfpm.phpPackage";
               description = ''
                 The PHP package to use for running this PHP-FPM pool.
               '';
@@ -74,9 +74,10 @@ in {
 
             phpOptions = mkOption {
               type = types.lines;
-              default = "";
+              default = fpmCfg.phpOptions;
+              defaultText = "config.services.phpfpm.phpOptions";
               description = ''
-                Options appended to the PHP configuration file <filename>php.ini</filename> used for this PHP-FPM pool.
+                "Options appended to the PHP configuration file <filename>php.ini</filename> used for this PHP-FPM pool."
               '';
             };
 
