From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/ntpd: block time-sync.target on ntpwait
Date: Sat, 01 Dec 2018 19:47:52 +0000
Message-ID: <51338.patch.c092b1c172c5@nixpkgs.nixlore.dev>
In-Reply-To: <51338@nixpkgs.nixlore.dev>
References: <51338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51338/commits/c092b1c172c5feca8b03ccc985cfa81b038bad9d
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 .../modules/services/networking/ntp/ntpd.nix  | 44 ++++++++++++-------
 1 file changed, 29 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/networking/ntp/ntpd.nix b/nixos/modules/services/networking/ntp/ntpd.nix
index 1197c84f0459..9a9463650621 100644
--- a/nixos/modules/services/networking/ntp/ntpd.nix
+++ b/nixos/modules/services/networking/ntp/ntpd.nix
@@ -30,9 +30,6 @@ let
 in
 
 {
-
-  ###### interface
-
   options = {
 
     services.ntp = {
@@ -92,14 +89,12 @@ in
 
   };
 
-
-  ###### implementation
-
   config = mkIf config.services.ntp.enable {
     meta.maintainers = with lib.maintainers; [ thoughtpolice ];
 
     # Make tools such as ntpq available in the system path.
     environment.systemPackages = [ pkgs.ntp ];
+
     services.timesyncd.enable = mkForce false;
 
     systemd.services.systemd-timedated.environment = { SYSTEMD_TIMEDATED_NTP_SERVICES = "ntpd.service"; };
@@ -114,15 +109,15 @@ in
     systemd.services.ntpd =
       { description = "NTP Daemon";
 
-        wantedBy = [ "multi-user.target" ];
-        wants = [ "time-sync.target" ];
-        before = [ "time-sync.target" ];
+        wantedBy  = [ "multi-user.target" ];
+        wants     = [ "ntp-adjusted-ntpd.service" ];
+        after     = [ "network.target" ];
+        conflicts = [ "openntpd.service" "chronyd.service" "systemd-timesyncd.service" ];
 
-        preStart =
-          ''
-            mkdir -m 0755 -p ${stateDir}
-            chown ${ntpUser} ${stateDir}
-          '';
+        preStart = ''
+          mkdir -m 0755 -p ${stateDir}
+          chown ${ntpUser} ${stateDir}
+        '';
 
         serviceConfig = {
           ExecStart = "@${ntp}/bin/ntpd ntpd -g ${ntpFlags}";
@@ -130,6 +125,25 @@ in
         };
       };
 
-  };
+    # Blocker for time-sync.target
+    systemd.services.ntp-adjusted-ntpd =
+      { description = "Initial NTP adjustment and measurement service (ntpd)";
+
+        requires = [ "ntpd.service" "time-sync.target" ];
+        before   = [ "time-sync.target" ];
+        after    = [ "ntpd.service" ];
+
+        path = [ pkgs.ntp ];
 
+        serviceConfig =
+          { ExecStart = "${ntp}/bin/ntp-wait -v";
+            Type = "oneshot";
+            RemainAfterExit = "yes";
+
+            ProtectHome = "yes";
+            ProtectSystem = "full";
+            PrivateTmp = "yes";
+          };
+      };
+  };
 }
