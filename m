From: "Joel Rivera" <rivera@joel.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/dockd: new service
Date: Sun, 04 Nov 2018 09:52:38 +0000
Message-ID: <49734.patch.69b069994b37@nixpkgs.nixlore.dev>
In-Reply-To: <49734@nixpkgs.nixlore.dev>
References: <49734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49734/commits/69b069994b37a077f1c922b67a25385e98f04b59
X-GitHub-Login: cyraxjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |   1 +
 nixos/modules/services/hardware/dockd.nix | 103 ++++++++++++++++++++++
 2 files changed, 104 insertions(+)
 create mode 100644 nixos/modules/services/hardware/dockd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 37e90232da2a..67ca32d55a8c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -270,6 +270,7 @@
   ./services/hardware/actkbd.nix
   ./services/hardware/bluetooth.nix
   ./services/hardware/brltty.nix
+  ./services/hardware/dockd.nix
   ./services/hardware/freefall.nix
   ./services/hardware/fwupd.nix
   ./services/hardware/illum.nix
diff --git a/nixos/modules/services/hardware/dockd.nix b/nixos/modules/services/hardware/dockd.nix
new file mode 100644
index 000000000000..a89abcdd7ef2
--- /dev/null
+++ b/nixos/modules/services/hardware/dockd.nix
@@ -0,0 +1,103 @@
+{ config, lib, pkgs, ...}:
+with lib;
+let
+  cfg = config.services.dockd;
+in
+{
+  ###############################################
+  options.services.dockd = {
+
+    enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        If enabled, run dockd as a systemd user service.
+      '';
+    };
+
+    dockedConfPath = mkOption {
+      type = types.str;
+      default = "/etc/dockd/docked.conf";
+      description = ''
+        Path to the file that will store the configuration of the
+        environment when the ThinkPad is placed on the dock.
+      '';
+    };
+
+    undockedConfPath = mkOption {
+      type = types.str;
+      default = "/etc/dockd/undocked.conf";
+      description = ''
+        Path to the file that will store the configuration of the
+         environment when the ThinkPad is removed from the dock.
+      '';
+    };
+
+    dockHookPath = mkOption {
+      type = types.str;
+      default = "/etc/dockd/dock.hook";
+      description = ''
+        Path to the executable to execute when the ThinkPad is placed
+        on the dock.
+        Ignored if the "dockHook" option is set.
+      '';
+    };
+
+    dockHook = mkOption {
+      type = types.str;
+      default = "";
+      description = ''
+        Script to be executed when the ThinkPad is placed on the dock.
+        If defined, the "dockHookPath" option will be ignored.
+      '';
+    };
+
+    undockHookPath = mkOption {
+      type = types.str;
+      default = "/etc/dockd/undock.hook";
+      description = ''
+        Path to the executable to trigger when the ThinkPad is removed
+        from the dock.
+        Ignored if the "undockHook" option is set.
+      '';
+    };
+
+    undockHook = mkOption {
+      type = types.str;
+      default = "";
+      description = ''
+        Script to be executed when the ThinkPad is removed from the dock.
+        If defined, the "undockHookPath" option will be ignored.
+      '';
+    };
+
+  };
+  ##################################################
+  config =
+  let
+    # override the paths on which the dockd executable
+    # should lookup for the configuration and hook scripts
+    dockd =
+     pkgs.dockd.override {
+       inherit (cfg) dockedConfPath undockedConfPath;
+       dockHookPath = (if cfg.dockHook != ""
+                       then pkgs.writeScript "dock.hook"
+                       else cfg.dockHookPath);
+       undockHookPath = (if cfg.undockHook != ""
+                         then pkgs.writeScript "undock.hook" cfg.undockHook
+                         else cfg.undockHookPath);
+     };
+  in mkIf cfg.enable {
+    services.acpid.enable = true; # required for libthinkpad
+    environment.systemPackages = [ dockd ];
+    systemd.user.services.dockd = {
+      description = "Lenovo ThinkPad Dock Daemon";
+      after = [ "acpid.service" ];
+      path = [ dockd ];
+      environment = { DISPLAY = ":0"; };
+      script = ''
+        dockd --daemon
+      '';
+    };
+  };
+}
