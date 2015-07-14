From: "Tanner Doshier" <doshitan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tarsnap-service: add persistent option for systemd timer
Date: Tue, 14 Jul 2015 23:21:03 +0000
Message-ID: <8823.patch.94c4fd3ef033@nixpkgs.nixlore.dev>
In-Reply-To: <8823@nixpkgs.nixlore.dev>
References: <8823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8823/commits/94c4fd3ef033e345ac456b460230d6cdfc7fd291
X-GitHub-Login: doshitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very useful for things like daily backups on a laptop (or any
not constantly running system) since one generally want them to happen
every day the system is awake regardless of if the machine was awake *at
the exact trigger time*. In order for this to work reliably, we wait
until we are sure we can connect to the server before backing up.
---
 nixos/modules/services/backup/tarsnap.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/tarsnap.nix b/nixos/modules/services/backup/tarsnap.nix
index 57121e238553..ce50f7a58eaf 100644
--- a/nixos/modules/services/backup/tarsnap.nix
+++ b/nixos/modules/services/backup/tarsnap.nix
@@ -110,6 +110,18 @@ in
                 '';
               };
 
+              persistent = mkOption {
+                type = types.bool;
+                default = false;
+                description = ''
+                  Store last trigger time on disk and when the timer is
+                  activated, the service unit is triggered immediately if it
+                  would have been triggered at least once during the time when
+                  the timer was inactive. This is useful to catch up on missed
+                  runs of the service when the machine was off.
+                '';
+              };
+
               aggressiveNetworking = mkOption {
                 type = types.bool;
                 default = false;
@@ -242,9 +254,11 @@ in
 
     systemd.services."tarsnap@" = {
       description = "Tarsnap archive '%i'";
-      requires    = [ "network.target" ];
+      requires    = [ "network-online.target" ];
+      after       = [ "network-online.target" ];
 
-      path = [ pkgs.tarsnap pkgs.coreutils ];
+      path = [ pkgs.tarsnap pkgs.coreutils pkgs.iputils ];
+      preStart = "while ! ping -q -c 1 betatest-server.tarsnap.com &> /dev/null; do true; done";
       scriptArgs = "%i";
       script = ''
         mkdir -p -m 0755 ${dirOf cfg.cachedir}
@@ -259,11 +273,13 @@ in
         IOSchedulingClass = "idle";
         NoNewPrivileges = "true";
         CapabilityBoundingSet = "CAP_DAC_READ_SEARCH";
+        PermissionsStartOnly = "true";
       };
     };
 
     systemd.timers = mapAttrs' (name: cfg: nameValuePair "tarsnap@${name}"
       { timerConfig.OnCalendar = cfg.period;
+        timerConfig.Persistent = cfg.persistent;
         wantedBy = [ "timers.target" ];
       }) cfg.archives;
 
