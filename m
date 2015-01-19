From: "Andrey Arapov" <arno@nixaid.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Execute a user defined commands
Date: Mon, 19 Jan 2015 09:59:15 +0000
Message-ID: <5848.patch.aec6570af81f@nixpkgs.nixlore.dev>
In-Reply-To: <5848@nixpkgs.nixlore.dev>
References: <5848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5848/commits/aec6570af81f03e0a5098d107c40426e6567328d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Service that allows to execute a user defined commands at "Multi-user Mode with Networking mode"
when NixOS starts. It is similar to /etc/rc.local feature but via systemd.
Adds NixOS parameters: services.rc-local.enable, services.rc-local.runCommands
---
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/services/system/rc-local.nix | 65 ++++++++++++++++++++++
 2 files changed, 66 insertions(+)
 create mode 100644 nixos/modules/services/system/rc-local.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2a2a7b004163..62af5aef5fac 100755
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -320,6 +320,7 @@
   ./services/system/dbus.nix
   ./services/system/kerberos.nix
   ./services/system/nscd.nix
+  ./services/system/rc-local.nix
   ./services/system/uptimed.nix
   ./services/torrent/deluge.nix
   ./services/torrent/peerflix.nix
diff --git a/nixos/modules/services/system/rc-local.nix b/nixos/modules/services/system/rc-local.nix
new file mode 100644
index 000000000000..c17ab60ca9c0
--- /dev/null
+++ b/nixos/modules/services/system/rc-local.nix
@@ -0,0 +1,65 @@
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
+          Execute a user defined commands at <literal>Multi-user Mode with Networking mode</literal>.
+        '';
+      };
+
+      runCommands = mkOption {
+        type = types.lines;
+        # Note: if syntax errors are detected in this file, the NixOS
+        # configuration will fail to build.
+        default = "";
+        description = ''
+          You can write here shell commands you want to be executed at <literal>Multi-user Mode with Networking mode</literal>.
+          Please specify full path to the executables.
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
+    systemd.services.rc-local = {
+      description   = "Execute a user defined commands";
+      wantedBy      = [ "multi-user.target" ];
+      after         = [ "network.target" ];
+
+      serviceConfig.ExecStart = pkgs.writeScript "rc.local"
+      ''
+      #! ${pkgs.stdenv.shell} -e
+      # Don't edit this file. Set the NixOS option ‘services.rc-local.runCommands’
+
+      ${cfg.runCommands}
+
+      exit 0
+      '';
+
+      serviceConfig.Type = "forking";
+    };
+
+  };
+
+}
