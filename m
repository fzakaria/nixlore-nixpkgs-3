From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slock service: init
Date: Fri, 14 Oct 2016 00:40:24 +0000
Message-ID: <19536.patch.3e336f62b62f@nixpkgs.nixlore.dev>
In-Reply-To: <19536@nixpkgs.nixlore.dev>
References: <19536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19536/commits/3e336f62b62f639fc7c8212903deaee9b26ed556
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently segfaults! I don't know why and I can't find the
suckless.org bug tracker. Any help is appreciated!

dmesg:
[32044.201974] slock[29777]: segfault at 0 ip 00007f8e33154bce sp 00007fffb4e49420 error 4 in libnss_files-2.24.so[7f8e3314f000+a000]
[32115.701816] slock[31514]: segfault at 0 ip 00007fc1d914fbce sp 00007ffce44fb900 error 4 in libnss_files-2.24.so[7fc1d914a000+a000]
[32122.491782] slock[31593]: segfault at 0 ip 00007f082f986bce sp 00007ffc1e1f3720 error 4 in libnss_files-2.24.so[7f082f981000+a000]
[32129.571144] slock[31702]: segfault at 0 ip 00007f86af449bce sp 00007fff4418d3f0 error 4 in libnss_files-2.24.so[7f86af444000+a000]
---
 nixos/modules/module-list.nix             |  3 +-
 nixos/modules/services/security/slock.nix | 86 +++++++++++++++++++++++
 2 files changed, 88 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/security/slock.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 403f326df3de..8d9c1f63c175 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -468,8 +468,9 @@
   ./services/security/munge.nix
   ./services/security/oauth2_proxy.nix
   ./services/security/physlock.nix
-  ./services/security/torify.nix
+  ./services/security/slock.nix
   ./services/security/tor.nix
+  ./services/security/torify.nix
   ./services/security/torsocks.nix
   ./services/system/cloud-init.nix
   ./services/system/dbus.nix
diff --git a/nixos/modules/services/security/slock.nix b/nixos/modules/services/security/slock.nix
new file mode 100644
index 000000000000..93810c628eb7
--- /dev/null
+++ b/nixos/modules/services/security/slock.nix
@@ -0,0 +1,86 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.slock;
+in {
+  ###### interface
+
+  options = {
+
+    services.slock = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to enable the <command>slock</command> screen locking
+          mechanism.
+
+          Enable this and then run <command>systemctl start slock</command> to
+          lock the screen.
+        '';
+      };
+
+      lockOn = {
+
+        suspend = mkOption {
+          type = types.bool;
+          default = true;
+          description = ''
+            Whether to lock screen with slock just before suspend.
+          '';
+        };
+
+        hibernate = mkOption {
+          type = types.bool;
+          default = true;
+          description = ''
+            Whether to lock screen with slock just before hibernate.
+          '';
+        };
+
+        extraTargets = mkOption {
+          type = types.listOf types.str;
+          default = [];
+          example = [ "display-manager.service" ];
+          description = ''
+            Other targets to lock the screen just before.
+
+            Useful if you want to e.g. both autologin to X11 so that
+            your <filename>~/.xsession</filename> gets executed and
+            still to have the screen locked so that the system can be
+            booted relatively unattended.
+          '';
+        };
+      };
+    };
+  };
+
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.slock ];
+
+    systemd.services.slock = {
+      enable = true;
+      description = "${pkgs.slock.meta.description}";
+      wantedBy = optional cfg.lockOn.suspend   "suspend.target"
+              ++ optional cfg.lockOn.hibernate "hibernate.target"
+              ++ cfg.lockOn.extraTargets;
+      before   = optional cfg.lockOn.suspend   "systemd-suspend.service"
+              ++ optional cfg.lockOn.hibernate "systemd-hibernate.service"
+              ++ cfg.lockOn.extraTargets;
+      serviceConfig.ExecStart = "${pkgs.slock}/bin/slock";
+      environment = {
+        DISPLAY = ":${toString (
+          let display = config.services.xserver.display;
+          in if display != null then display else 0
+        )}";
+      };
+    };
+  };
+
+}
