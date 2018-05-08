From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] taking into account reviews
Date: Tue, 08 May 2018 02:30:21 +0000
Message-ID: <40160.patch.59c70294856c@nixpkgs.nixlore.dev>
In-Reply-To: <40160@nixpkgs.nixlore.dev>
References: <40160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40160/commits/59c70294856c91357427b3e310a259ec2bd72830
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/telnet.nix | 35 ++++++++++++++-----
 1 file changed, 26 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-servers/telnet.nix b/nixos/modules/services/web-servers/telnet.nix
index ceab9dc04c1c..b500c02bb0f8 100644
--- a/nixos/modules/services/web-servers/telnet.nix
+++ b/nixos/modules/services/web-servers/telnet.nix
@@ -5,6 +5,7 @@ with lib;
 let
   cfg = config.services.telnet;
 
+  user = "telnetd";
 in
 {
 
@@ -15,38 +16,54 @@ in
       type = types.bool;
       description = ''
         Enable telnetd.
+        Only use in trusted networks as there is no encryption.
       '';
     };
 
     port = mkOption {
-      default = 12345;
+      default = 23;
       type = types.int;
       description = ''
-        Port on which to listen.
+        Port to listen to.
       '';
     };
 
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to automatically open the specified ports in the firewall.
+      '';
+    };
   };
 
   config = mkIf config.services.telnet.enable {
 
-    networking.firewall.allowedUDPPorts =  [ cfg.port ];
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
 
-    users.extraUsers.telnetd.uid = config.ids.uids.telnetd;
-    users.extraGroups.telnetd.gid = config.ids.gids.telnetd;
+    users.extraUsers = singleton {
+      name = user;
+      description = "Telnet daemon";
+    };
+
+      users.extraGroups = singleton {
+        name = "telnetd";
+      };
 
 
     systemd.services.telnetd = {
       description = "Telnet server";
+      wantedBy = [ "multi-user.target" ];
 
       script = "${pkgs.busybox}/bin/telnetd -p ${toString cfg.port}";
+
       serviceConfig = {
-        User = "telnetd";
+        User = user;
         Group = "telnetd";
-        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
-        # RuntimeDirectory = [ "telnetd" ];
+        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE=+ep";
+        RuntimeDirectory = [ "telnetd" ];
+        Restart = "always";
       };
-      wantedBy = [ "multi-user.target" ];
     };
   };
 
