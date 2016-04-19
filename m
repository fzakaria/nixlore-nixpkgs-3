From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] php: create a dev ouptut
Date: Tue, 19 Apr 2016 12:05:28 +0000
Message-ID: <14822.patch.5660bbcea818@nixpkgs.nixlore.dev>
In-Reply-To: <14822@nixpkgs.nixlore.dev>
References: <14822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14822/commits/5660bbcea8180055df34438461b6ec49a8e4fcaa
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This moves files depending on build inputs to a separate output.
---
 nixos/modules/services/web-servers/apache-httpd/default.nix | 4 ++--
 nixos/modules/services/web-servers/phpfpm.nix               | 4 ++--
 pkgs/development/interpreters/php/default.nix               | 2 ++
 3 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index 7953729c00cd..2c0091d40421 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -337,7 +337,7 @@ let
         allModules =
           concatMap (svc: svc.extraModulesPre) allSubservices
           ++ map (name: {inherit name; path = "${httpd}/modules/mod_${name}.so";}) apacheModules
-          ++ optional enablePHP { name = "php5"; path = "${php}/modules/libphp5.so"; }
+          ++ optional enablePHP { name = "php5"; path = "${php.out}/modules/libphp5.so"; }
           ++ concatMap (svc: svc.extraModules) allSubservices
           ++ extraForeignModules;
       in concatMapStrings load allModules
@@ -406,7 +406,7 @@ let
         ([ mainCfg.phpOptions ] ++ (map (svc: svc.phpOptions) allSubservices));
     }
     ''
-      cat ${php}/etc/php-recommended.ini > $out
+      cat ${php.out}/etc/php-recommended.ini > $out
       echo "$options" >> $out
     '';
 
diff --git a/nixos/modules/services/web-servers/phpfpm.nix b/nixos/modules/services/web-servers/phpfpm.nix
index 6a60000ce19e..330992088c51 100644
--- a/nixos/modules/services/web-servers/phpfpm.nix
+++ b/nixos/modules/services/web-servers/phpfpm.nix
@@ -37,8 +37,8 @@ in {
 
       phpPackage = mkOption {
         type = types.package;
-        default = pkgs.php;
-        defaultText = "pkgs.php";
+        default = pkgs.php.out;
+        defaultText = "pkgs.php.out";
         description = ''
           The PHP package to use for running the FPM service.
         '';
diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 50d91affbfc9..fdc9f859f995 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -255,6 +255,8 @@ let
         calendarSupport = config.php.calendar or true;
       };
 
+      outputs = [ "dev" "out" ];
+
       configurePhase = ''
         # Don't record the configure flags since this causes unnecessary
         # runtime dependencies.
