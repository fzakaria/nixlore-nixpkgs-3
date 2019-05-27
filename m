From: =?utf-8?q?Rauno_V=C3=A4li?= <rauno@oyenetwork.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/pixiecore: serviceConfig now uses cap_net_bind_service and DynamicUser
Date: Mon, 27 May 2019 11:35:55 +0000
Message-ID: <62113.patch.c1a9f92726b7@nixpkgs.nixlore.dev>
In-Reply-To: <62113@nixpkgs.nixlore.dev>
References: <62113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62113/commits/c1a9f92726b7dfcc1be1779620dfd2153c518ec3
X-GitHub-Login: RaunoVV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pixiecore.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
index a71f80c2c442..7bbfc2f6772a 100644
--- a/nixos/modules/services/networking/pixiecore.nix
+++ b/nixos/modules/services/networking/pixiecore.nix
@@ -81,14 +81,6 @@ in
   };
 
   config = mkIf cfg.enable {
-    users.users.pixiecore = {
-      isSystemUser = true;
-      group = "pixiecore";
-      home = "/var/cache/pixiecore";
-      createHome = true;
-    };
-
-    users.groups.pixiecore = {};
 
     systemd.services.pixiecore = {
       description = "Netboot server";
@@ -98,9 +90,10 @@ in
       serviceConfig = {
         Type="simple";
         PIDFile="/run/pixiecore.pid";
+        DynamicUser="yes";
+        AmbientCapabilities = "cap_net_bind_service";
         ExecStart  = "${pkgs.pixiecore}/bin/pixiecore boot ${cfg.kernel} ${cfg.initrd} ${optionalString (cfg.cmdLine != "") "--cmdline=\\\'${cfg.cmdLine}\\\'"} ${optionalString cfg.debug "--debug"} ${optionalString cfg.logTimestamps "--log-timestamps"} ${optionalString cfg.dhcpNoBind "--dhcp-no-bind"} ${optionalString (cfg.listen != "") "--listen-addr ${cfg.listen}"} ${optionalString (cfg.port != 0) "--port ${toString cfg.port}"} ${optionalString (cfg.statusPort!= 0) "--status-port ${toString cfg.statusPort}"}";
-        User = "pixiecore";
-        Group = "pixiecore";
+
       };
     };
 
