From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cage: init
Date: Wed, 19 Feb 2020 19:58:01 +0000
Message-ID: <80561.patch.3c5c3971145b@nixpkgs.nixlore.dev>
In-Reply-To: <80561@nixpkgs.nixlore.dev>
References: <80561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80561/commits/3c5c3971145b26a44baca202d3c376d5ff19bead
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a cage module to nixos. This can be used to make kiosk-style
systems that boot directly to a single application. The user (demo by
default) is automatically logged in by this service and the
program (xterm by default) is automatically started.

This is useful for some embedded, single-user systems where we want
automatic booting. To keep the system secure, the user should have
limited priveleges.

Based on the service provided in the Cage wiki here:

https://github.com/Hjdskes/cage/wiki/Starting-Cage-on-boot-with-systemd
---
 nixos/modules/module-list.nix           |  1 +
 nixos/modules/services/wayland/cage.nix | 82 +++++++++++++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 nixos/modules/services/wayland/cage.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9957fdbb5c40..13d1eb8b8b55 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -801,6 +801,7 @@
   ./services/ttys/agetty.nix
   ./services/ttys/gpm.nix
   ./services/ttys/kmscon.nix
+  ./services/wayland/cage.nix
   ./services/web-apps/atlassian/confluence.nix
   ./services/web-apps/atlassian/crowd.nix
   ./services/web-apps/atlassian/jira.nix
diff --git a/nixos/modules/services/wayland/cage.nix b/nixos/modules/services/wayland/cage.nix
new file mode 100644
index 000000000000..a021cfa12889
--- /dev/null
+++ b/nixos/modules/services/wayland/cage.nix
@@ -0,0 +1,82 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.services.cage;
+in {
+  options.services.cage.enable = mkEnableOption ''
+    Enable the Cage Kiosk service.
+  '';
+
+  options.services.cage.user = mkOption {
+    type = types.str;
+    default = "demo";
+    description = ''
+      User to log-in as.
+    '';
+  };
+
+  options.services.cage.program = mkOption {
+    type = types.path;
+    default = "${pkgs.xterm}/bin/xterm";
+    description = ''
+      Program to run in cage.
+    '';
+  };
+
+  config = mkIf cfg.enable {
+
+    # The service is partially based off of the one provided in the
+    # cage wiki at
+    # https://github.com/Hjdskes/cage/wiki/Starting-Cage-on-boot-with-systemd.
+    systemd.services."cage@" = {
+      enable = true;
+      after = [ "systemd-user-sessions.service" "plymouth-quit.service" "dbus.socket" "systemd-logind.service" "getty@%i.service" "plymouth-deactivate.service" ];
+      before = [ "graphical.target" ];
+      wants = [ "dbus.socket" "systemd-logind.service" "plymouth-deactivate.service" ];
+      wantedBy = [ "graphical.target" ];
+      conflicts = [ "getty@%i.service" "plymouth-quit.service" "plymouth-quit-wait.service" ];
+
+      restartIfChanged = false;
+      serviceConfig = {
+        ExecStart = "${pkgs.cage}/bin/cage -d -- ${cfg.program}";
+        User = cfg.user;
+
+        # ConditionPathExists = "/dev/tty0";
+        IgnoreSIGPIPE = "no";
+
+        # Log this user with utmp, letting it show up with commands 'w' and
+        # 'who'. This is needed since we replace (a)getty.
+        UtmpIdentifier = "%I";
+        UtmpMode = "user";
+        # A virtual terminal is needed.
+        TTYPath = "/dev/%I";
+        TTYReset = "yes";
+        TTYVHangup = "yes";
+        TTYVTDisallocate = "yes";
+        # Fail to start if not controlling the virtual terminal.
+        StandardInput = "tty-fail";
+        StandardOutput = "syslog";
+        StandardError = "syslog";
+        # Set up a full (custom) user session for the user, required by Cage.
+        PAMName = "cage";
+      };
+    };
+
+    security.pam.services.cage.text = ''
+      auth    required pam_unix.so nullok
+      account required pam_unix.so
+      session required pam_unix.so
+      session required ${pkgs.systemd}/lib/security/pam_systemd.so
+    '';
+
+    systemd.targets.graphical.wants = [ "cage@tty1.service" ];
+
+    systemd.defaultUnit = "graphical.target";
+
+  };
+
+  meta.maintainers = with lib.maintainers; [ matthewbauer ];
+
+}
