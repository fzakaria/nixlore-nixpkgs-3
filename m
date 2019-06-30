From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/phpfpm: add option globalPhpOptions
Date: Sun, 30 Jun 2019 20:50:49 +0000
Message-ID: <63962.patch.0a73b2b302d9@nixpkgs.nixlore.dev>
In-Reply-To: <63962@nixpkgs.nixlore.dev>
References: <63962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63962/commits/0a73b2b302d9a42687f9cdcf4945c1a58b7476ba
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/phpfpm/default.nix   | 21 +++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index 5c650210f9f9..0a834d87ee46 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -32,9 +32,12 @@ let
     nixDefaults = ''
       sendmail_path = "/run/wrappers/bin/sendmail -t -i"
     '';
-    passAsFile = [ "nixDefaults" "phpOptions" ];
+    globalPhpOptions = ''
+      ${cfg.globalPhpOptions}
+    '';
+    passAsFile = [ "nixDefaults" "globalPhpOptions" "phpOptions" ];
   } ''
-    cat $phpPackage/etc/php.ini $nixDefaultsPath $phpOptionsPath > $out
+    cat $phpPackage/etc/php.ini $nixDefaultsPath $globalPhpOptionsPath $phpOptionsPath > $out
   '';
 
 in {
@@ -51,6 +54,20 @@ in {
         '';
       };
 
+      globalPhpOptions = mkOption {
+        type = types.lines;
+        default = "";
+        example = ''
+          display_errors = off
+          display_startup_errors = off
+          open_basedir = /dev/urandom:/proc/cpuinfo:/proc/meminfo:/etc/ssl/certs:/var/www
+          disable_functions = exec,passthru,shell_exec,system
+        '';
+        description = ''
+          Global options appended to the PHP configuration file <filename>php.ini</filename> used for all PHP-FPM pools.
+        '';
+      };
+
       pools = mkOption {
         default = {};
         type = types.attrsOf (types.submodule {
