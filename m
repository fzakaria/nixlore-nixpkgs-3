From: "Finn Behrens" <me@kloenk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/onionbalance: init module
Date: Sun, 15 Mar 2020 07:41:28 +0000
Message-ID: <82638.patch.0f7da9cfc271@nixpkgs.nixlore.dev>
In-Reply-To: <82638@nixpkgs.nixlore.dev>
References: <82638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82638/commits/0f7da9cfc2718ff422f5a199141e38cdfbd71fc1
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/security/onionbalance.nix        | 74 +++++++++++++++++++
 2 files changed, 75 insertions(+)
 create mode 100644 nixos/modules/services/security/onionbalance.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f361163ca631..0f849cbbadb6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -801,6 +801,7 @@
   ./services/security/nginx-sso.nix
   ./services/security/oauth2_proxy.nix
   ./services/security/oauth2_proxy_nginx.nix
+  ./services/security/onionbalance.nix
   ./services/security/privacyidea.nix
   ./services/security/physlock.nix
   ./services/security/shibboleth-sp.nix
diff --git a/nixos/modules/services/security/onionbalance.nix b/nixos/modules/services/security/onionbalance.nix
new file mode 100644
index 000000000000..19d106a6ffa0
--- /dev/null
+++ b/nixos/modules/services/security/onionbalance.nix
@@ -0,0 +1,74 @@
+{ config, lib, pkgs, ... }:
+
+let
+  inherit (lib) mkEnableOption mkIf mkOption types;
+
+  cfg = config.services.onionbalance;
+in {
+  options = {
+    services.onionbalance = {
+      enable = mkEnableOption "Onionbalance load balancer";
+
+      settings = mkOption {
+        type = types.attrs;
+        default = { };
+        example = {
+          services = [{
+            instances = [{
+              address =
+                "wmilwokvqistssclrjdi5arzrctn6bznkwmosvfyobmyv2fc3idbpwyd.onion";
+              name = "node1";
+            }];
+            key =
+              "/run/secrets/mvfqbrdcl2ldfkcr5q4577z6c6crujtj2bwfcvbfwlxvz3e53gg46sid.key";
+          }];
+        };
+        description = ''
+          Config file for onionbalance https://onionbalance.readthedocs.io/en/latest.'';
+      };
+
+      verbosity = mkOption {
+        type = types.enum [ "debug" "info" "warning" "error" "critical" ];
+        default = "info";
+        description = "Minimum verbosity level for logging.";
+      };
+
+      tor.controlPort = mkOption {
+        type = types.nullOr (types.either types.int types.str);
+        default = config.services.tor.controlPort;
+        description = "Tor controller port";
+      };
+    };
+  };
+
+  # implementation
+  config = mkIf cfg.enable {
+
+    services.tor.enable = true;
+
+    systemd.services.onionbalance = {
+      wantedBy = [ "multi-user.target" ];
+      after = [ "networking.target" "tor.service" ];
+
+      serviceConfig = {
+        User = "onionbalance";
+        Group = "tor";
+      };
+
+      script = let
+        configFile =
+          pkgs.writeText "config.json" (builtins.toJSON cfg.settings);
+      in ''
+        ${pkgs.onionbalance}/bin/onionbalance -v ${cfg.verbosity} -c ${configFile} -p ${
+          toString cfg.tor.controlPort
+        }
+      '';
+    };
+
+    users.users.onionbalance = {
+      description = "onionbalance Daemon User";
+      createHome = false;
+      extraGroups = [ "tor" ];
+    };
+  };
+}
