From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] phpfpm service: add target and slice
Date: Wed, 25 Jan 2017 22:27:50 +0000
Message-ID: <22154.patch.ec4ead0bfee9@nixpkgs.nixlore.dev>
In-Reply-To: <22154@nixpkgs.nixlore.dev>
References: <22154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22154/commits/ec4ead0bfee965be95e596d39d4b076e9fe01267
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/phpfpm/default.nix   | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index f1161c9e19ff..488bd3fe0ef1 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -4,6 +4,7 @@ with lib;
 
 let
   cfg = config.services.phpfpm;
+  enabled = cfg.poolConfigs != {} || cfg.pools != {};
 
   stateDir = "/run/phpfpm";
 
@@ -119,18 +120,30 @@ in {
     };
   };
 
-  config = {
+  config = mkIf enabled {
+
+    systemd.slices.phpfpm = {
+      description = "PHP FastCGI Process manager pools slice";
+    };
+
+    systemd.targets.phpfpm = {
+      description = "PHP FastCGI Process manager pools target";
+      wantedBy = [ "multi-user.target" ];
+    };
+
     systemd.services = flip mapAttrs' poolConfigs (pool: poolConfig:
       nameValuePair "phpfpm-${pool}" {
-        description = "PHP FastCGI Process Manager for pool ${pool}";
+        description = "PHP FastCGI Process Manager service for pool ${pool}";
         after = [ "network.target" ];
-        wantedBy = [ "multi-user.target" ];
+        wantedBy = [ "phpfpm.target" ];
+        partOf = [ "phpfpm.target" ];
         preStart = ''
           mkdir -p ${stateDir}
         '';
         serviceConfig = let
           cfgFile = fpmCfgFile pool poolConfig;
         in {
+          Slice = "phpfpm.slice";
           PrivateTmp = true;
           PrivateDevices = true;
           ProtectSystem = "full";
