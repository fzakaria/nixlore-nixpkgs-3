From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/snapper: rename cleanup interval option
Date: Thu, 31 Dec 2026 12:04:10 +0000
Message-ID: <609799.patch.58f375132e7b@nixpkgs.nixlore.dev>
In-Reply-To: <609799@nixpkgs.nixlore.dev>
References: <609799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609799/commits/58f375132e7b650c68934c3dd17904f548155c67
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/modules/services/misc/snapper.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index ed4d2ca317bc..c246a98eb805 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -156,6 +156,13 @@ let
 in
 
 {
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "services" "snapper" "cleanupInterval" ]
+      [ "services" "snapper" "cleanupAwakeInterval" ]
+    )
+  ];
+
   options.services.snapper = {
 
     snapshotRootOnBoot = lib.mkOption {
@@ -189,11 +196,14 @@ in
       '';
     };
 
-    cleanupInterval = lib.mkOption {
+    cleanupAwakeInterval = lib.mkOption {
       type = lib.types.str;
       default = "1d";
       description = ''
-        Cleanup interval.
+        Cleanup interval measured in time while the system is awake.
+        The timer uses `OnUnitActiveSec`, which resets on reboot and pauses
+        while suspended.
+        Cleanup additionally takes place 10 minutes after a reboot.
 
         The format is described in
         {manpage}`systemd.time(7)`.
@@ -320,7 +330,7 @@ in
         wantedBy = [ "timers.target" ];
         requires = [ "local-fs.target" ];
         timerConfig.OnBootSec = "10m";
-        timerConfig.OnUnitActiveSec = cfg.cleanupInterval;
+        timerConfig.OnUnitActiveSec = cfg.cleanupAwakeInterval;
       };
 
       systemd.services.snapper-boot = lib.mkIf cfg.snapshotRootOnBoot {
