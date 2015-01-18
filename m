From: "Andrey Arapov" <arno@nixaid.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Enables /etc/rc.local compatibility via systemd Adds NixOS parameters: services.rc-local.enable, services.rc-local.localCommands
Date: Sun, 18 Jan 2015 14:07:48 +0000
Message-ID: <5825.patch.ea04a484341a@nixpkgs.nixlore.dev>
In-Reply-To: <5825@nixpkgs.nixlore.dev>
References: <5825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5825/commits/ea04a484341ac35c62f1e829c013a1463680b0c9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/services/system/rc-local.nix | 72 ++++++++++++++++++++++
 2 files changed, 73 insertions(+)
 create mode 100644 nixos/modules/services/system/rc-local.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bd9551fa1997..22b17164c839 100755
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -319,6 +319,7 @@
   ./services/system/dbus.nix
   ./services/system/kerberos.nix
   ./services/system/nscd.nix
+  ./services/system/rc-local.nix
   ./services/system/uptimed.nix
   ./services/torrent/deluge.nix
   ./services/torrent/peerflix.nix
diff --git a/nixos/modules/services/system/rc-local.nix b/nixos/modules/services/system/rc-local.nix
new file mode 100644
index 000000000000..d27fc25aaaef
--- /dev/null
+++ b/nixos/modules/services/system/rc-local.nix
@@ -0,0 +1,72 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.rc-local;
+
+in
+
+{
+
+  ###### interface
+
+  options = {
+    services.rc-local = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Enable /etc/rc.local compatibility via systemd
+        '';
+      };
+
+      localCommands = mkOption {
+        type = types.lines;
+        # Note: if syntax errors are detected in this file, the NixOS
+        # configuration will fail to build.
+        default = "";
+        description = ''
+          This string contains the contents of the
+          <filename>/etc/rc.local</filename> file.
+
+          You can write here shell commands you want to be executed at the start of the NixOS.
+          Please use full path to the executables.
+        '';
+      };
+
+    };
+  };
+
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+
+    environment.etc = [
+    { source = pkgs.writeScript "rc.local"
+      ''
+      #! ${pkgs.stdenv.shell} -e
+      # Don't edit this file. Set the NixOS option ‘services.rc-local.localCommands’
+      ${cfg.localCommands}
+
+      exit 0
+      '';
+      target = "rc.local";
+    } ];
+
+    systemd.services.rc-local = {
+      description   = "Execute /etc/rc.local";
+      wantedBy      = [ "multi-user.target" ];
+      after         = [ "network.target" ];
+
+      serviceConfig.ExecStart = "/etc/rc.local";
+      serviceConfig.Type = "oneshot";
+      serviceConfig.RemainAfterExit = true;
+    };
+
+  };
+
+}
