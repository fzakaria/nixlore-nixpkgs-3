From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/phpfpm: rename option socketName to listenSocketName
Date: Sun, 30 Jun 2019 20:50:51 +0000
Message-ID: <63962.patch.fdc93af72a58@nixpkgs.nixlore.dev>
In-Reply-To: <63962@nixpkgs.nixlore.dev>
References: <63962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63962/commits/fdc93af72a589bd16577a99a4b75b210d06d4d12
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/phpfpm/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index 05677479daac..b04a02ac37d4 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -22,7 +22,7 @@ let
     ${cfg.globalExtraConfig}
 
     [${pool}]
-    ${optionalString (cfg.pools.${pool}.listenTCP == "") "listen = /run/phpfpm-${pool}/${cfg.pools.${pool}.socketName}.sock"}
+    ${optionalString (cfg.pools.${pool}.listenTCP == "") "listen = /run/phpfpm-${pool}/${cfg.pools.${pool}.listenSocketName}.sock"}
     ${optionalString (cfg.pools.${pool}.listenTCP != "") "listen = ${cfg.pools.${pool}.listenTCP}"}
     ${cfg.pools.${pool}.extraConfig}
   '';
@@ -73,12 +73,12 @@ in {
         default = {};
         type = types.attrsOf (types.submodule {
           options = {
-            socketName = mkOption {
+            listenSocketName = mkOption {
               type = types.str;
               example = "php-fpm";
               description = ''
                 The socket name on which to accept FastCGI requests.
-                Socket opens at path "/run/phpfpm-''${pool}/''${socketName}.sock"
+                Socket opens at path "/run/phpfpm-''${pool}/''${listenSocketName}.sock"
               '';
             };
 
@@ -143,7 +143,7 @@ in {
         example = literalExample ''
           {
             mypool = {
-              socketName = "example";
+              listenSocketName = "example";
               phpPackage = pkgs.php;
               user = "phpfpm";
               group = "phpfpm";
