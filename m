From: "Pavan Rikhi" <pavan.rikhi+agit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] profile-sync-daemon: refactor module
Date: Sun, 14 Dec 2014 05:45:26 +0000
Message-ID: <5326.patch.25da0e251854@nixpkgs.nixlore.dev>
In-Reply-To: <5326@nixpkgs.nixlore.dev>
References: <5326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5326/commits/25da0e25185423abb5e38846362535d7b5b4092f
X-GitHub-Login: prikhi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktops/profile-sync-daemon.nix      | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/desktops/profile-sync-daemon.nix b/nixos/modules/services/desktops/profile-sync-daemon.nix
index c662c5d0fa64..d66ecef2385a 100644
--- a/nixos/modules/services/desktops/profile-sync-daemon.nix
+++ b/nixos/modules/services/desktops/profile-sync-daemon.nix
@@ -6,18 +6,20 @@ let
   cfg = config.services.psd;
 
   configFile = ''
-    ${if cfg.users != [ ] then ''
+    ${optionalString (cfg.users != [ ]) ''
       USERS="${concatStringsSep " " cfg.users}"
-    '' else ""}
+    ''}
 
-    ${if cfg.browsers != [ ] then ''
+    ${optionalString (cfg.browsers != [ ]) ''
       BROWSERS="${concatStringsSep " " cfg.browsers}"
-    '' else ""}
+    ''}
 
     ${optionalString (cfg.volatile != "") "VOLATILE=${cfg.volatile}"}
     ${optionalString (cfg.daemonFile != "") "DAEMON_FILE=${cfg.daemonFile}"}
   '';
+
 in {
+
   options.services.psd = with types; {
     enable = mkOption {
       type = bool;
@@ -84,7 +86,6 @@ in {
   };
 
   config = mkIf cfg.enable {
-
     systemd = {
       services = {
         psd = {
@@ -103,7 +104,6 @@ in {
             Type = "oneshot";
             RemainAfterExit = "yes";
             ExecStart = "${pkgs.profile-sync-daemon}/bin/profile-sync-daemon sync";
-
             ExecStop = "${pkgs.profile-sync-daemon}/bin/profile-sync-daemon unsync";
           };
         };
@@ -124,7 +124,7 @@ in {
       };
 
       timers.psd-resync = {
-        description = "Timer for profile sync daemon - 1 Hour";
+        description = "Timer for profile sync daemon - ${cfg.resyncTimer}";
         partOf = [ "psd-resync.service" "psd.service" ];
 
         timerConfig = {
