From: "Thomas Dy" <thatsmydoing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus: add tls_config option
Date: Tue, 26 Mar 2019 06:40:22 +0000
Message-ID: <58337.patch.3123b8a8d78d@nixpkgs.nixlore.dev>
In-Reply-To: <58337@nixpkgs.nixlore.dev>
References: <58337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58337/commits/3123b8a8d78d78227a7e463e2142670fef4b2f97
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option is required for monitoring setups with custom TLS settings.
---
 .../monitoring/prometheus/default.nix         | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index cc703573d8cd..3c24c79954af 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -179,6 +179,52 @@ let
           Optional http login credentials for metrics scraping.
         '';
       };
+      tls_config = mkOption {
+        type = types.nullOr (types.submodule {
+          options = {
+            ca_file = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              description = ''
+                CA certificate to validate API server certificate with.
+              '';
+            };
+            cert_file = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              description = ''
+                Certificate file for client cert authentication to the server.
+              '';
+            };
+            key_file = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              description = ''
+                Key file for client cert authentication to the server.
+              '';
+            };
+            server_name = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              description = ''
+                ServerName extension to indicate the name of the server.
+              '';
+            };
+            insecure_skip_verify = mkOption {
+              type = types.bool;
+              default = false;
+              description = ''
+                Disable validation of the server certificate.
+              '';
+            };
+          };
+        });
+        default = null;
+        apply = x: mapNullable _filter x;
+        description = ''
+          Optional TLS configuration for metrics scraping.
+        '';
+      };
       dns_sd_configs = mkOption {
         type = types.listOf promTypes.dns_sd_config;
         default = [];
