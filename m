From: "Ed Cragg" <ed.cragg@eipi.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] domoticz: add module
Date: Thu, 30 Apr 2020 12:42:32 +0000
Message-ID: <86404.patch.c7683646526e@nixpkgs.nixlore.dev>
In-Reply-To: <86404@nixpkgs.nixlore.dev>
References: <86404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86404/commits/c7683646526e3b5630b27c5e157bdca088500262
X-GitHub-Login: nuxeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix            |  1 +
 nixos/modules/services/misc/domoticz.nix | 89 ++++++++++++++++++++++++
 2 files changed, 90 insertions(+)
 create mode 100644 nixos/modules/services/misc/domoticz.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 89677970dd9a..9b707b978ded 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -432,6 +432,7 @@
   ./services/misc/dysnomia.nix
   ./services/misc/disnix.nix
   ./services/misc/docker-registry.nix
+  ./services/misc/domoticz.nix
   ./services/misc/errbot.nix
   ./services/misc/etcd.nix
   ./services/misc/ethminer.nix
diff --git a/nixos/modules/services/misc/domoticz.nix b/nixos/modules/services/misc/domoticz.nix
new file mode 100644
index 000000000000..42b4218aa094
--- /dev/null
+++ b/nixos/modules/services/misc/domoticz.nix
@@ -0,0 +1,89 @@
+{ lib, pkgs, config, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.domoticz;
+  pkgDesc = "Domoticz home automation";
+
+in {
+
+  options = {
+
+    services.domoticz = {
+      enable = mkEnableOption pkgDesc;
+
+      user = mkOption {
+        type = types.str;
+        default = "domoticz";
+        description = "domoticz user";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "domoticz";
+        description = "domoticz group";
+      };
+
+      extraGroups = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        description = "Extra groups to add to domoticz user";
+      };
+
+      stateDir = mkOption {
+        type = types.path;
+        default = "/var/lib/domoticz/";
+        description = "The state directory for domoticz";
+        example = "/home/bob/.domoticz/";
+      };
+
+      bind = mkOption {
+        type = types.str;
+        default = "0.0.0.0";
+        description = "IP address to bind to.";
+      };
+
+      port = mkOption {
+        type = types.int;
+        default = 8080;
+        description = "Port to bind to for HTTP, set to 0 to disable HTTP.";
+      };
+
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    users.users."domoticz" = {
+      name = cfg.user;
+      group = cfg.group;
+      extraGroups = cfg.extraGroups;
+      home = cfg.stateDir;
+      createHome = true;
+      description = pkgDesc;
+    };
+
+    users.groups."domoticz" = {
+      name = cfg.group;
+    };
+
+    systemd.services."domoticz" = {
+      description = pkgDesc;
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        Restart = "always";
+        ExecStart = ''
+          ${pkgs.domoticz}/bin/domoticz -noupdates -www ${toString cfg.port} -wwwbind ${cfg.bind} -sslwww 0 -userdata ${cfg.stateDir} -approot ${pkgs.domoticz}/share/domoticz/ -pidfile /var/run/domoticz.pid
+        '';
+      };
+    };
+
+  };
+
+}
