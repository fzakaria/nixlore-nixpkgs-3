From: "Martin Milata" <martin@martinmilata.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matomo: option for geolocation support
Date: Mon, 23 Dec 2019 02:27:33 +0000
Message-ID: <76200.patch.75c505ce4278@nixpkgs.nixlore.dev>
In-Reply-To: <76200@nixpkgs.nixlore.dev>
References: <76200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76200/commits/75c505ce42787aed3ffaecf81ea8fc85eb2864bf
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Option that:

 * enables services.geoip-updater.enable
 * checks that the city database is among the updated databases
 * symlinks the database to matomo dataDir
---
 nixos/modules/services/web-apps/matomo.nix | 23 +++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
index 352cc4c647bc..06323589109f 100644
--- a/nixos/modules/services/web-apps/matomo.nix
+++ b/nixos/modules/services/web-apps/matomo.nix
@@ -11,6 +11,7 @@ let
   pool = user;
   phpExecutionUnit = "phpfpm-${pool}";
   databaseService = "mysql.service";
+  geoDB = "GeoLite2-City.mmdb";
 
   fqdn =
     let
@@ -69,6 +70,16 @@ in {
         '';
       };
 
+      geolocation = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Support for geolocation using GeoIP2. Uses <option>services.geoip-updater.enable</option>.
+
+          In Matomo administration, you need to choose the "GeoIP 2 (Php)" location provider under System > Geolocation.
+        '';
+      };
+
       nginx = mkOption {
         type = types.nullOr (types.submodule (
           recursiveUpdate
@@ -110,7 +121,11 @@ in {
     assertions = [ {
         assertion = cfg.nginx != null || cfg.webServerUser != null;
         message = "Either services.matomo.nginx or services.matomo.nginx.webServerUser is mandatory";
-    }];
+    }]
+    ++ optional cfg.geolocation {
+      assertion = builtins.elem "${geoDB}.gz" config.services.geoip-updater.databases;
+      message = ''services.matomo.geolocation needs "${geoDB}.gz" in services.geoip-updater.databases'';
+    };
 
     users.users.${user} = {
       isSystemUser = true;
@@ -289,6 +304,12 @@ in {
         '';
       }];
     };
+
+    services.geoip-updater.enable = mkIf cfg.geolocation true;
+    systemd.tmpfiles.rules = mkIf cfg.geolocation [
+      "d ${dataDir}/misc          0770 matomo matomo - -"
+      "L ${dataDir}/misc/${geoDB} -    -      -      - ${config.services.geoip-updater.databaseDir}/${geoDB}"
+    ];
   };
 
   meta = {
