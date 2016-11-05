From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cjdns: Improving systemd unit description
Date: Sat, 05 Nov 2016 08:21:27 +0000
Message-ID: <20177.patch.96d297d9ab4d@nixpkgs.nixlore.dev>
In-Reply-To: <20177@nixpkgs.nixlore.dev>
References: <20177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20177/commits/96d297d9ab4d8aeb2c87cfb02598cbe17caf566f
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cjdns.nix | 28 ++++++++++++++++++---
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
index 7e981183353d..9d62161c9d2b 100644
--- a/nixos/modules/services/networking/cjdns.nix
+++ b/nixos/modules/services/networking/cjdns.nix
@@ -204,11 +204,28 @@ in
     boot.kernelModules = [ "tun" ];
 
     # networking.firewall.allowedUDPPorts = ...
-
+    systemd.services.cjdns-restart = {
+      description = "cjdns: restart after resuming from sleep, hibernation, hybrid-sleep and hybrid-suspend; and other failures";
+      wantedBy = ["sleep.target"];
+      bindsTo = ["network-online.target"];
+      after = ["sleep.target" "network-online.target"];
+
+      script = 
+        "
+          ${config.systemd.package}/bin/systemctl systemctl reset-failed cjdns.service
+          ${config.systemd.package}/bin/systemctl restart cjdns.service
+        ";
+      postStop = "${config.systemd.package}/bin/systemctl systemctl reset-failed cjdns-restart.service";
+      serviceConfig = {
+        StartLimitInterval = 0; 
+        };
+    };
+      
     systemd.services.cjdns = {
       description = "cjdns: routing engine designed for security, scalability, speed and ease of use";
       wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
+      after = [ "network-online.target" ];
+      bindsTo = [ "network-online.target" ];
 
       preStart = if cfg.confFile != null then "" else ''
         [ -e /etc/cjdns.keys ] && source /etc/cjdns.keys
@@ -241,10 +258,13 @@ in
                 | ${pkg}/bin/cjdroute
          ''
       );
-
+      
+      onFailure = ["cjdns-restart.service"];
       serviceConfig = {
         Type = "forking";
-        Restart = "on-failure";
+        Restart = "always";
+        StartLimitInterval = 0;
+        RestartSec = 1;
         CapabilityBoundingSet = "CAP_NET_ADMIN CAP_NET_RAW";
         AmbientCapabilities = "CAP_NET_ADMIN CAP_NET_RAW";
         ProtectSystem = "full";
