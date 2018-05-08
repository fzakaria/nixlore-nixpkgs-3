From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] still trying to bind...
Date: Tue, 08 May 2018 02:30:23 +0000
Message-ID: <40160.patch.5e7bcd48ede0@nixpkgs.nixlore.dev>
In-Reply-To: <40160@nixpkgs.nixlore.dev>
References: <40160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40160/commits/5e7bcd48ede0b09009ebfaee9ab5584b8186f92c
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/telnet.nix | 26 ++++++++++---------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/web-servers/telnet.nix b/nixos/modules/services/web-servers/telnet.nix
index b500c02bb0f8..ce21c4807946 100644
--- a/nixos/modules/services/web-servers/telnet.nix
+++ b/nixos/modules/services/web-servers/telnet.nix
@@ -43,32 +43,34 @@ in
 
     users.extraUsers = singleton {
       name = user;
+      group = "telnetd";
       description = "Telnet daemon";
     };
 
-      users.extraGroups = singleton {
-        name = "telnetd";
-      };
-
+    # users.extraGroups = singleton {
+    #   name = "telnetd";
+    # };
 
     systemd.services.telnetd = {
       description = "Telnet server";
       wantedBy = [ "multi-user.target" ];
 
-      script = "${pkgs.busybox}/bin/telnetd -p ${toString cfg.port}";
+      # binds by default to ipv6 ?
+      # script = "${pkgs.busybox}/bin/telnetd -p ${toString cfg.port} -b 127.0.0.1";
 
       serviceConfig = {
+        # defaults to ipv6 otherwise ?
+        ExecStart="${pkgs.busybox}/bin/telnetd -p ${toString cfg.port} -b 127.0.0.1";
         User = user;
         Group = "telnetd";
-        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE=+ep";
-        RuntimeDirectory = [ "telnetd" ];
+        AmbientCapabilities="CAP_NET_BIND_SERVICE";
+        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE=+eip";
+        # RuntimeDirectory = [ "telnetd" ];
         Restart = "always";
+        RestartSec = "500ms";
+        # StartLimitInterval = 86400;
+        StartLimitBurst = 5;
       };
     };
   };
-
-
-  meta.maintainers = with maintainers; [ teto ];
-
 }
-
