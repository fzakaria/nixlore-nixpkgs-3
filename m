From: "Giorgio Gallo" <giorgio.gallo@bitnic.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/snapper: use systemd units from upstream
Date: Fri, 18 Dec 2026 16:42:42 +0000
Message-ID: <604300.patch.67594f520a27@nixpkgs.nixlore.dev>
In-Reply-To: <604300@nixpkgs.nixlore.dev>
References: <604300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604300/commits/67594f520a273faa91880dd020e9e4318f7be970
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/snapper.nix | 68 +++++++------------------
 1 file changed, 18 insertions(+), 50 deletions(-)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index ed4d2ca317bc..18f47f1b2d66 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -162,7 +162,11 @@ in
       type = lib.types.bool;
       default = false;
       description = ''
-        Whether to snapshot root on boot
+        Whether to snapshot root on boot.
+
+        If you enable this, you'll also have to provide a `root` configuration
+        (using `services.snapper.configs.root`, or creating
+        `/etc/snapper/configs/root` by other means).
       '';
     };
 
@@ -274,63 +278,27 @@ in
         // (lib.optionalAttrs (cfg.filters != null) { "snapper/filters/default.txt".text = cfg.filters; });
       };
 
+
       services.dbus.packages = [ pkgs.snapper ];
 
-      systemd.services.snapperd = {
-        description = "DBus interface for snapper";
-        inherit documentation;
-        serviceConfig = {
-          Type = "dbus";
-          BusName = "org.opensuse.Snapper";
-          ExecStart = "${pkgs.snapper}/bin/snapperd";
-          CapabilityBoundingSet = "CAP_DAC_OVERRIDE CAP_FOWNER CAP_CHOWN CAP_FSETID CAP_SETFCAP CAP_SYS_ADMIN CAP_SYS_MODULE CAP_IPC_LOCK CAP_SYS_NICE";
-          LockPersonality = true;
-          NoNewPrivileges = false;
-          PrivateNetwork = true;
-          ProtectHostname = true;
-          RestrictAddressFamilies = "AF_UNIX";
-          RestrictRealtime = true;
-        };
-      };
+      systemd.packages = [ pkgs.snapper ];
 
-      systemd.services.snapper-timeline = {
-        description = "Timeline of Snapper Snapshots";
-        inherit documentation;
-        requires = [ "local-fs.target" ];
-        serviceConfig.ExecStart = "${pkgs.snapper}/lib/snapper/systemd-helper --timeline";
-      };
+      systemd.timers.snapper-timeline.wantedBy = [ "timers.target" ];
+      systemd.timers.snapper-cleanup.wantedBy = [ "timers.target" ];
 
-      systemd.timers.snapper-timeline = {
-        wantedBy = [ "timers.target" ];
-        timerConfig = {
-          Persistent = cfg.persistentTimer;
-          OnCalendar = cfg.snapshotInterval;
-        };
-      };
+      systemd.timers.snapper-boot.wantedBy = lib.optional cfg.snapshotRootOnBoot "timers.target";
 
-      systemd.services.snapper-cleanup = {
-        description = "Cleanup of Snapper Snapshots";
-        inherit documentation;
-        serviceConfig.ExecStart = "${pkgs.snapper}/lib/snapper/systemd-helper --cleanup";
-      };
+      # to enable snbk:
+      # systemd.timers.snapper-backup.wantedBy = [ "timers.target" ];
+      # systemd.services.snapper-sync.wantedBy = [ "timers.target" ];
 
-      systemd.timers.snapper-cleanup = {
-        description = "Cleanup of Snapper Snapshots";
-        inherit documentation;
-        wantedBy = [ "timers.target" ];
-        requires = [ "local-fs.target" ];
-        timerConfig.OnBootSec = "10m";
-        timerConfig.OnUnitActiveSec = cfg.cleanupInterval;
+      systemd.timers.snapper-timeline.timerConfig = {
+        Persistent = cfg.persistentTimer;
+        OnCalendar = cfg.snapshotInterval;
       };
 
-      systemd.services.snapper-boot = lib.mkIf cfg.snapshotRootOnBoot {
-        description = "Take snapper snapshot of root on boot";
-        inherit documentation;
-        serviceConfig.ExecStart = "${pkgs.snapper}/bin/snapper --config root create --cleanup-algorithm number --description boot";
-        serviceConfig.Type = "oneshot";
-        requires = [ "local-fs.target" ];
-        wantedBy = [ "multi-user.target" ];
-        unitConfig.ConditionPathExists = "/etc/snapper/configs/root";
+      systemd.timers.snapper-cleanup.timerConfig = {
+        OnUnitActiveSec = cfg.cleanupInterval;
       };
 
       assertions = lib.concatMap (
