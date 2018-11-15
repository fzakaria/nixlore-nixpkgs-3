From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/spruned: init module
Date: Thu, 15 Nov 2018 02:42:06 +0000
Message-ID: <50382.patch.8311ab29521c@nixpkgs.nixlore.dev>
In-Reply-To: <50382@nixpkgs.nixlore.dev>
References: <50382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50382/commits/8311ab29521ced8a43ed2b0f78c7684f42923e73
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a nixos module for spruned, the lightweight Bitcoin pseudonode

Needs root because of ping.

Signed-off-by: William Casarin <jb55@jb55.com>
---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/networking/spruned.nix | 51 +++++++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 nixos/modules/services/networking/spruned.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9ccb6dd205e4..986d0da258e2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -609,6 +609,7 @@
   ./services/networking/smokeping.nix
   ./services/networking/softether.nix
   ./services/networking/spiped.nix
+  ./services/networking/spruned.nix
   ./services/networking/squid.nix
   ./services/networking/sslh.nix
   ./services/networking/ssh/lshd.nix
diff --git a/nixos/modules/services/networking/spruned.nix b/nixos/modules/services/networking/spruned.nix
new file mode 100644
index 000000000000..b23db78f878b
--- /dev/null
+++ b/nixos/modules/services/networking/spruned.nix
@@ -0,0 +1,51 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.spruned;
+
+  cliArgs = "--datadir ${cfg.dataDir} --network bitcoin.${cfg.network} ${cfg.extraArguments}";
+in
+{
+  options = {
+    services.spruned = {
+      enable = mkEnableOption "The spruned lightweight Bitcoin pseudonode daemon service";
+      dataDir = mkOption {
+        type = types.str;
+        default = "/var/lib/spruned";
+        description = ''
+          Directory to store cached block data and spruned logs.
+        '';
+      };
+      network = mkOption {
+        type = types.enum [ "mainnet" "testnet" ];
+        default = "mainnet";
+        description = ''
+          Whether to use Bitcoin mainnet or testnet.
+        '';
+      };
+      extraArguments = mkOption {
+        type = types.separatedString " ";
+        example = "--mempoolsize 20 --debug";
+        default = "";
+        description = ''
+          Additional arguments to be passed to spruned.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.user.services.spruned = {
+      description = "spruned service";
+      after = [ "local-fs.target" "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Restart = "on-abort";
+        ExecStart = "${pkgs.spruned}/bin/spruned ${cliArgs}";
+      };
+    };
+  };
+}
