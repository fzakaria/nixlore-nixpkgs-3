From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prometheus-collectd-exporter: submodule is not needed for collectdBinary
Date: Sun, 10 Sep 2017 16:06:32 +0000
Message-ID: <29212.patch.c0a474d9b832@nixpkgs.nixlore.dev>
In-Reply-To: <29212@nixpkgs.nixlore.dev>
References: <29212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29212/commits/c0a474d9b832bc78b90e9a4a504bd983ec025059
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus/collectd-exporter.nix          | 72 +++++++++----------
 1 file changed, 33 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/collectd-exporter.nix b/nixos/modules/services/monitoring/prometheus/collectd-exporter.nix
index cb26baaa8232..f8a5b9576a11 100644
--- a/nixos/modules/services/monitoring/prometheus/collectd-exporter.nix
+++ b/nixos/modules/services/monitoring/prometheus/collectd-exporter.nix
@@ -33,44 +33,37 @@ in {
         '';
       };
 
-      collectdBinary = mkOption {
-        description = ''
-          Configure collection via the collectd binary network protocol.
-        '';
-        type = (types.submodule {
-          options = {
-            enable = mkEnableOption "collectd binary protocol receiver";
-
-            authFile = mkOption {
-              default = null;
-              type = types.nullOr types.path;
-              description = "File mapping user names to pre-shared keys (passwords).";
-            };
-
-            port = mkOption {
-              type = types.int;
-              default = 25826;
-              description = ''Network address on which to accept collectd binary network packets.'';
-            };
-
-            listenAddress = mkOption {
-              type = types.nullOr types.str;
-              default = null;
-              example = "0.0.0.0";
-              description = ''
-                Address to listen on for binary network packets.
-              '';
-            };
-
-            securityLevel = mkOption {
-              type = types.enum ["None" "Sign" "Encrypt"];
-              default = "None";
-              description = ''
-                Minimum required security level for accepted packets.
-              '';
-            };
-          };
-        });
+      collectdBinary = {
+        enable = mkEnableOption "collectd binary protocol receiver";
+
+        authFile = mkOption {
+          default = null;
+          type = types.nullOr types.path;
+          description = "File mapping user names to pre-shared keys (passwords).";
+        };
+
+        port = mkOption {
+          type = types.int;
+          default = 25826;
+          description = ''Network address on which to accept collectd binary network packets.'';
+        };
+
+        listenAddress = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          example = "0.0.0.0";
+          description = ''
+            Address to listen on for binary network packets.
+            '';
+        };
+
+        securityLevel = mkOption {
+          type = types.enum ["None" "Sign" "Encrypt"];
+          default = "None";
+          description = ''
+            Minimum required security level for accepted packets.
+            '';
+        };
       };
 
       extraFlags = mkOption {
@@ -109,7 +102,8 @@ in {
   };
 
   config = mkIf cfg.enable {
-    networking.firewall.allowedTCPPorts = (optional cfg.openFirewall cfg.port) ++ (optional (cfg.openFirewall && cfg.collectdBinary.enable) cfg.collectdBinary.port);
+    networking.firewall.allowedTCPPorts = (optional cfg.openFirewall cfg.port) ++
+      (optional (cfg.openFirewall && cfg.collectdBinary.enable) cfg.collectdBinary.port);
 
     systemd.services.prometheus-collectd-exporter = {
       description = "Prometheus exporter for Collectd metrics";
