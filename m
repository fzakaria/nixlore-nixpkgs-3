From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/chrony: block time-sync.target on waitsync
Date: Sat, 01 Dec 2018 19:47:53 +0000
Message-ID: <51338.patch.0d530221fb44@nixpkgs.nixlore.dev>
In-Reply-To: <51338@nixpkgs.nixlore.dev>
References: <51338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51338/commits/0d530221fb44bdeadd81d8c2b39646cc834a3b9f
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 .../services/networking/ntp/chrony.nix        | 36 +++++++++++++------
 1 file changed, 25 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index c74476c7a155..c41308f0cbc1 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -67,7 +67,7 @@ in
 
       extraFlags = mkOption {
         default = [];
-        example = [ "-s" ];
+        example = [ "-s" "-F1" ];
         type = types.listOf types.str;
         description = "Extra flags passed to the chronyd command.";
       };
@@ -76,7 +76,6 @@ in
 
   config = mkIf cfg.enable {
     meta.maintainers = with lib.maintainers; [ thoughtpolice ];
-
     environment.systemPackages = [ pkgs.chrony ];
 
     users.groups = singleton
@@ -97,15 +96,13 @@ in
     systemd.services.systemd-timedated.environment = { SYSTEMD_TIMEDATED_NTP_SERVICES = "chronyd.service"; };
 
     systemd.services.chronyd =
-      { description = "chrony NTP daemon";
-
-        wantedBy = [ "multi-user.target" ];
-        wants    = [ "time-sync.target" ];
-        before   = [ "time-sync.target" ];
-        after    = [ "network.target" ];
-        conflicts = [ "ntpd.service" "systemd-timesyncd.service" ];
+      { description   = "Chrony NTP daemon";
+        documentation = [ "man:chronyd(8)" "man:chrony.conf(5)" "https://chrony.tuxfamily.org" ];
 
-        path = [ pkgs.chrony ];
+        wantedBy  = [ "multi-user.target" ];
+        wants     = [ "ntp-adjusted-chrony.service" ];
+        after     = [ "network.target" ];
+        conflicts = [ "openntpd.service" "ntpd.service" "systemd-timesyncd.service" ];
 
         preStart = ''
           mkdir -m 0755 -p ${stateDir}
@@ -122,9 +119,26 @@ in
             ProtectHome = "yes";
             ProtectSystem = "full";
             PrivateTmp = "yes";
-
           };
+      };
+
+    # Blocker for time-sync.target
+    systemd.services.ntp-adjusted-chrony =
+      { description = "initial NTP adjustment and measurement (chrony)";
+
+        requires = [ "chronyd.service" "time-sync.target" ];
+        before   = [ "time-sync.target" ];
+        after    = [ "chronyd.service" ];
+
+        serviceConfig =
+          { ExecStart = "${pkgs.chrony}/bin/chronyc waitsync";
+            Type = "oneshot";
+            RemainAfterExit = "yes";
 
+            ProtectHome = "yes";
+            ProtectSystem = "full";
+            PrivateTmp = "yes";
+          };
       };
   };
 }
