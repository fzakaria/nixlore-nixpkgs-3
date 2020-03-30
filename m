From: "Finn Behrens" <me@kloenk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/xonotic: init
Date: Mon, 30 Mar 2020 09:18:58 +0000
Message-ID: <83761.patch.20bd4749630e@nixpkgs.nixlore.dev>
In-Reply-To: <83761@nixpkgs.nixlore.dev>
References: <83761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83761/commits/20bd4749630eb2ae950d5f8dd14e258936cd0c26
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix            |  1 +
 nixos/modules/services/games/xonotic.nix | 88 ++++++++++++++++++++++++
 2 files changed, 89 insertions(+)
 create mode 100644 nixos/modules/services/games/xonotic.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1ff5f5ff0c25..0bf7939a4f65 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -333,6 +333,7 @@
   ./services/games/minetest-server.nix
   ./services/games/openarena.nix
   ./services/games/terraria.nix
+  ./services/games/xonotic.nix
   ./services/hardware/acpid.nix
   ./services/hardware/actkbd.nix
   ./services/hardware/bluetooth.nix
diff --git a/nixos/modules/services/games/xonotic.nix b/nixos/modules/services/games/xonotic.nix
new file mode 100644
index 000000000000..290339d6ceef
--- /dev/null
+++ b/nixos/modules/services/games/xonotic.nix
@@ -0,0 +1,88 @@
+{ config, lib, pkgs, ... }:
+
+let
+  inherit (lib) mkEnableOption mkIf mkOption types;
+
+  cfg = config.services.xonotic;
+
+  serverModule = types.submodule ({ name, ... }: {
+    options = {
+  
+      hostName = mkOption {
+        type = types.str;
+        description = "name of the server";
+        default = name;
+      };
+
+      port = mkOption {
+        type = types.ints.u16;
+        description = "server port";
+        default = 26000;
+      };
+
+      options = mkOption {
+        type = types.lines;
+        description = "server config written in server.cfg";
+        example = ''
+          sv_public 1
+        '';
+        default = "";
+      };
+    };
+  });
+in {
+  options = {
+    services.xonotic = {
+      enable = mkEnableOption "Xonotic servers";
+
+      servers = mkOption {
+        type = types.loaOf serverModule;
+        default = {};
+        description = "available serves";
+      };
+
+      dataDir = mkOption {
+        type = types.str;
+        default = "/var/lib/xonotic";
+        description = "directory for xonotic state";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.users.xonotic = {
+      description = "xonetic server service user";
+      home = cfg.dataDir;
+      createHome = true;
+      isSystemUser = true;
+    };
+
+    systemd.services = (lib.mapAttrs' (name: config:
+    let
+      userDir = "${cfg.dataDir}/${name}";
+    in lib.nameValuePair "xonotic-${name}" {
+      description = "Xonotic server ${config.hostName}";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        ExecStart = "${pkgs.xonotic-dedicated}/bin/xonotic-dedicated -userdir ${userDir}";
+        Restart = "always";
+        User = "xonotic";
+        WorkingDirectory = userDir;
+      };
+
+      preStart = let
+          configFile = pkgs.writeText "server.cfg" ''
+            hostname "${config.hostName}"
+            port ${toString config.port}
+            ${config.options}
+          '';
+        in ''
+          mkdir -p ${userDir}/data/
+          ln -sf ${configFile} ${userDir}/data/server.cfg
+          chown -R xonotic ${userDir}
+      '';
+    }) cfg.servers);
+  };
+}
