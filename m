From: "Samuel Leathers" <samuel.leathers@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hledger: initial web/api services
Date: Sat, 19 May 2018 16:53:36 +0000
Message-ID: <40777.patch.4a75b2aea2b3@nixpkgs.nixlore.dev>
In-Reply-To: <40777@nixpkgs.nixlore.dev>
References: <40777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40777/commits/4a75b2aea2b3963f5cfddfecb3c23b9b41218c00
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |   1 +
 nixos/modules/services/web-apps/hledger.nix | 141 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |   1 +
 3 files changed, 143 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/hledger.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d5cfd87520c5..f6a3fb500a60 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -647,6 +647,7 @@
   ./services/web-apps/atlassian/crowd.nix
   ./services/web-apps/atlassian/jira.nix
   ./services/web-apps/frab.nix
+  ./services/web-apps/hledger.nix
   ./services/web-apps/mattermost.nix
   ./services/web-apps/nexus.nix
   ./services/web-apps/pgpkeyserver-lite.nix
diff --git a/nixos/modules/services/web-apps/hledger.nix b/nixos/modules/services/web-apps/hledger.nix
new file mode 100644
index 000000000000..cb99c05e947f
--- /dev/null
+++ b/nixos/modules/services/web-apps/hledger.nix
@@ -0,0 +1,141 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.hledger;
+
+in
+
+{
+  options = {
+    services.hledger = {
+      web = {
+        enable = mkEnableOption "hledger-web accounting webserver";
+        listenHost = mkOption {
+          type = types.str;
+          default = "127.0.0.1";
+          description = ''
+            Address and port this hledger-web instance listens to.
+          '';
+        };
+        listenPort = mkOption {
+          type = types.str;
+          default = "5000";
+          description = ''
+            Port this hledger-web instance listens to.
+          '';
+        };
+        baseURL = mkOption {
+          type = types.str;
+          default = "http://127.0.0.1:${cfg.web.listenPort}/";
+          description = ''
+            Base URL of this hledger-web instance.
+          '';
+        };
+      };
+      api = {
+        enable = mkEnableOption "hledger-api accounting apiserver";
+        listenHost = mkOption {
+          type = types.str;
+          default = "127.0.0.1";
+          description = ''
+            Address and port this hledger-api instance listens to.
+          '';
+        };
+        listenPort = mkOption {
+          type = types.str;
+          default = "8001";
+          description = ''
+            Port this hledger-api instance listens to.
+          '';
+        };
+      };
+
+      statePath = mkOption {
+        type = types.str;
+        default = "/var/lib/hledger";
+        description = "hledger working directory";
+      };
+
+      stateFileName = mkOption {
+        type = types.str;
+        default = ".hledger.journal";
+        description = "hledger filename";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "hledger";
+        description = ''
+          User which runs the hledger-web service.
+        '';
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "hledger";
+        description = ''
+          Group which runs the hledger-web service.
+        '';
+      };
+
+    };
+  };
+
+  config = mkMerge [ (mkIf (cfg.web.enable || cfg.api.enable) {
+    users.extraUsers = optionalAttrs (cfg.user == "hledger") (singleton {
+      name = "hledger";
+      group = cfg.group;
+      home = cfg.statePath;
+      createHome = true;
+    });
+
+    users.extraGroups = optionalAttrs (cfg.group == "hledger") (singleton {
+      name = "hledger";
+    });
+
+  }) (mkIf cfg.web.enable {
+    systemd.services.hledger-web = {
+      description = "hledger-web accounting";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      preStart = ''
+        mkdir -p ${cfg.statePath}
+        chown -R ${cfg.user}:${cfg.group} ${cfg.statePath}
+        touch ${cfg.statePath}/${cfg.stateFileName}
+      '';
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        PermissionsStartOnly = true;
+        ExecStart = "${pkgs.hledger-web}/bin/hledger-web --serve --base-url=${cfg.web.baseURL} --host ${cfg.web.listenHost} --port ${cfg.web.listenPort} --file ${cfg.statePath}/${cfg.stateFileName}";
+        WorkingDirectory = "${cfg.statePath}";
+        Restart = "always";
+        RestartSec = "10";
+      };
+    };
+  }) (mkIf cfg.api.enable {
+    systemd.services.hledger-api = {
+      description = "hledger-api accounting";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      preStart = ''
+        mkdir -p ${cfg.statePath}
+        chown -R ${cfg.user}:${cfg.group} ${cfg.statePath}
+        touch ${cfg.statePath}/${cfg.stateFileName}
+      '';
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        PermissionsStartOnly = true;
+        ExecStart = "${pkgs.hledger-api}/bin/hledger-api --host ${cfg.api.listenHost} --port ${cfg.api.listenPort} --file ${cfg.statePath}/${cfg.stateFileName}";
+        WorkingDirectory = "${cfg.statePath}";
+        Restart = "always";
+        RestartSec = "10";
+      };
+    };
+  })];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 71a7c18144da..4546e591d50c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16263,6 +16263,7 @@ with pkgs;
   hledger = haskell.lib.justStaticExecutables haskellPackages.hledger;
   hledger-ui = haskell.lib.justStaticExecutables haskellPackages.hledger-ui;
   hledger-web = haskell.lib.justStaticExecutables haskellPackages.hledger-web;
+  hledger-api = haskell.lib.justStaticExecutables haskellPackages.hledger-api;
 
   homebank = callPackage ../applications/office/homebank {
     gtk = gtk3;
