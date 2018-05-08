From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mic92 patch
Date: Tue, 08 May 2018 02:30:24 +0000
Message-ID: <40160.patch.09a9710684d1@nixpkgs.nixlore.dev>
In-Reply-To: <40160@nixpkgs.nixlore.dev>
References: <40160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40160/commits/09a9710684d1e470ac85472fd6e57a35e1896e41
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/telnet.nix | 30 +++++--------------
 1 file changed, 8 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/web-servers/telnet.nix b/nixos/modules/services/web-servers/telnet.nix
index ce21c4807946..7fc527e42c91 100644
--- a/nixos/modules/services/web-servers/telnet.nix
+++ b/nixos/modules/services/web-servers/telnet.nix
@@ -4,11 +4,7 @@ with lib;
 
 let
   cfg = config.services.telnet;
-
-  user = "telnetd";
-in
-{
-
+in {
   options.services.telnet = {
 
     enable = mkOption {
@@ -42,34 +38,24 @@ in
     networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
 
     users.extraUsers = singleton {
-      name = user;
+      name = "telnetd";
       group = "telnetd";
       description = "Telnet daemon";
     };
 
-    # users.extraGroups = singleton {
-    #   name = "telnetd";
-    # };
+    users.extraGroups = singleton {
+      name = "telnetd";
+    };
 
     systemd.services.telnetd = {
       description = "Telnet server";
       wantedBy = [ "multi-user.target" ];
 
-      # binds by default to ipv6 ?
-      # script = "${pkgs.busybox}/bin/telnetd -p ${toString cfg.port} -b 127.0.0.1";
-
       serviceConfig = {
-        # defaults to ipv6 otherwise ?
-        ExecStart="${pkgs.busybox}/bin/telnetd -p ${toString cfg.port} -b 127.0.0.1";
-        User = user;
+        ExecStart="${pkgs.busybox}/bin/telnetd -p ${toString cfg.port} -F";
+        User = "telnetd";
         Group = "telnetd";
-        AmbientCapabilities="CAP_NET_BIND_SERVICE";
-        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE=+eip";
-        # RuntimeDirectory = [ "telnetd" ];
-        Restart = "always";
-        RestartSec = "500ms";
-        # StartLimitInterval = 86400;
-        StartLimitBurst = 5;
+        AmbientCapabilities = "cap_net_bind_service";
       };
     };
   };
