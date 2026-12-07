From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/77] Nixos/system: made tmpfiles generator backend switchable
Date: Mon, 07 Dec 2026 12:52:14 +0000
Message-ID: <598753.patch.45a9e61b4a25@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/45a9e61b4a25cac25141e8895cfa57d95f90c18a
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/system/boot/systemd/tmpfiles.nix  | 120 +++++++++---------
 1 file changed, 62 insertions(+), 58 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
index 69d1628c85f0..21f88e8a0743 100644
--- a/nixos/modules/system/boot/systemd/tmpfiles.nix
+++ b/nixos/modules/system/boot/systemd/tmpfiles.nix
@@ -148,6 +148,10 @@ let
 in
 {
   options = {
+    system.tmpfiles.systemd.enable = lib.mkEnableOption "systemd tmpfiles" // {
+      default = true;
+    };
+
     systemd.tmpfiles.rules = mkOption {
       type = types.listOf types.str;
       default = [ ];
@@ -194,7 +198,7 @@ in
     };
   };
 
-  config = {
+  config = mkIf config.system.tmpfiles.systemd.enable {
     warnings =
       let
         paths = lib.filter (path: path != null && lib.hasPrefix "/etc/tmpfiles.d/" path) (
@@ -229,63 +233,6 @@ in
         ) cfg.settings
       ));
 
-    systemd.additionalUpstreamSystemUnits = [
-      "systemd-tmpfiles-clean.service"
-      "systemd-tmpfiles-clean.timer"
-      "systemd-tmpfiles-setup-dev-early.service"
-      "systemd-tmpfiles-setup-dev.service"
-      "systemd-tmpfiles-setup.service"
-    ];
-
-    systemd.additionalUpstreamUserUnits = [
-      "systemd-tmpfiles-clean.service"
-      "systemd-tmpfiles-clean.timer"
-      "systemd-tmpfiles-setup.service"
-    ];
-
-    # Allow systemd-tmpfiles to be restarted by switch-to-configuration. This
-    # service is not pulled into the normal boot process. It only exists for
-    # switch-to-configuration.
-    #
-    # This needs to be a separate unit because it does not execute
-    # systemd-tmpfiles with `--boot` as that is supposed to only be executed
-    # once at boot time.
-    #
-    # Keep this aligned with the upstream `systemd-tmpfiles-setup.service` unit.
-    systemd.services."systemd-tmpfiles-resetup" = {
-      description = "Re-setup tmpfiles on a system that is already running.";
-
-      requiredBy = [ "sysinit-reactivation.target" ];
-      after = [
-        "local-fs.target"
-        "systemd-sysusers.service"
-        "systemd-journald.service"
-      ];
-      before = [
-        "sysinit-reactivation.target"
-        "shutdown.target"
-      ];
-      conflicts = [ "shutdown.target" ];
-      restartTriggers = [ config.environment.etc."tmpfiles.d".source ];
-
-      unitConfig.DefaultDependencies = false;
-
-      serviceConfig = {
-        Type = "oneshot";
-        RemainAfterExit = true;
-        ExecStart = "systemd-tmpfiles --create --remove --exclude-prefix=/dev";
-        SuccessExitStatus = "DATAERR CANTCREAT";
-        ImportCredential = [
-          "tmpfiles.*"
-          "loging.motd"
-          "login.issue"
-          "network.hosts"
-          "ssh.authorized_keys.root"
-        ];
-        RestrictSUIDSGID = false;
-      };
-    };
-
     environment.etc = {
       "tmpfiles.d".source =
         (pkgs.symlinkJoin {
@@ -360,6 +307,63 @@ in
       "R! /etc/shadow.lock                   -    -    -    - -"
     ];
 
+    systemd.additionalUpstreamSystemUnits = [
+      "systemd-tmpfiles-clean.service"
+      "systemd-tmpfiles-clean.timer"
+      "systemd-tmpfiles-setup-dev-early.service"
+      "systemd-tmpfiles-setup-dev.service"
+      "systemd-tmpfiles-setup.service"
+    ];
+
+    systemd.additionalUpstreamUserUnits = [
+      "systemd-tmpfiles-clean.service"
+      "systemd-tmpfiles-clean.timer"
+      "systemd-tmpfiles-setup.service"
+    ];
+
+    # Allow systemd-tmpfiles to be restarted by switch-to-configuration. This
+    # service is not pulled into the normal boot process. It only exists for
+    # switch-to-configuration.
+    #
+    # This needs to be a separate unit because it does not execute
+    # systemd-tmpfiles with `--boot` as that is supposed to only be executed
+    # once at boot time.
+    #
+    # Keep this aligned with the upstream `systemd-tmpfiles-setup.service` unit.
+    systemd.services."systemd-tmpfiles-resetup" = {
+      description = "Re-setup tmpfiles on a system that is already running.";
+
+      requiredBy = [ "sysinit-reactivation.target" ];
+      after = [
+        "local-fs.target"
+        "systemd-sysusers.service"
+        "systemd-journald.service"
+      ];
+      before = [
+        "sysinit-reactivation.target"
+        "shutdown.target"
+      ];
+      conflicts = [ "shutdown.target" ];
+      restartTriggers = [ config.environment.etc."tmpfiles.d".source ];
+
+      unitConfig.DefaultDependencies = false;
+
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        ExecStart = "systemd-tmpfiles --create --remove --exclude-prefix=/dev";
+        SuccessExitStatus = "DATAERR CANTCREAT";
+        ImportCredential = [
+          "tmpfiles.*"
+          "loging.motd"
+          "login.issue"
+          "network.hosts"
+          "ssh.authorized_keys.root"
+        ];
+        RestrictSUIDSGID = false;
+      };
+    };
+
     boot.initrd.systemd = {
       additionalUpstreamUnits = [
         "systemd-tmpfiles-setup-dev-early.service"
