From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update cjdns.nix
Date: Sat, 05 Nov 2016 08:21:29 +0000
Message-ID: <20177.patch.1c277285504c@nixpkgs.nixlore.dev>
In-Reply-To: <20177@nixpkgs.nixlore.dev>
References: <20177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20177/commits/1c277285504cbbc11a9b48ce71e7e0d1cc01aea1
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cjdns.nix | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
index 5f4b2bcfbf7d..9718ca416783 100644
--- a/nixos/modules/services/networking/cjdns.nix
+++ b/nixos/modules/services/networking/cjdns.nix
@@ -204,24 +204,10 @@ in
     boot.kernelModules = [ "tun" ];
 
     # networking.firewall.allowedUDPPorts = ...
-    systemd.services.cjdns-restart = {
-      description = "cjdns: restart after resuming from sleep, hibernation, hybrid-sleep and hybrid-suspend; and other failures";
-      wantedBy = ["sleep.target"];
-      bindsTo = ["network-online.target"];
-      after = ["sleep.target" "network-online.target"];
-
-      script = 
-        "
-          ${config.systemd.package}/bin/systemctl restart cjdns.service
-        ";
-      serviceConfig = {
-        StartLimitInterval = 0; 
-        };
-    };
-      
+
     systemd.services.cjdns = {
       description = "cjdns: routing engine designed for security, scalability, speed and ease of use";
-      wantedBy = [ "multi-user.target" ];
+      wantedBy = [ "multi-user.target" "sleep.target"];
       after = [ "network-online.target" ];
       bindsTo = [ "network-online.target" ];
 
@@ -257,7 +243,6 @@ in
          ''
       );
       
-      onFailure = ["cjdns-restart.service"];
       serviceConfig = {
         Type = "forking";
         Restart = "always";
