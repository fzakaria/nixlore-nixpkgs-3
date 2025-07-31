From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Update nixos/modules/services/security/fail2ban-dashboard.nix
Date: Thu, 31 Jul 2025 08:49:38 +0000
Message-ID: <429780.patch.4d169609387c@nixpkgs.nixlore.dev>
In-Reply-To: <429780@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780/commits/4d169609387cb446f8698b9b52b55184e2f3ac52
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 .../services/security/fail2ban-dashboard.nix  | 65 +++++++++++++++++--
 1 file changed, 60 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
index 76b3a8713aa1..e8714f575e23 100644
--- a/nixos/modules/services/security/fail2ban-dashboard.nix
+++ b/nixos/modules/services/security/fail2ban-dashboard.nix
@@ -15,11 +15,66 @@ in
 
       package = lib.mkPackageOption pkgs "fail2ban-dashboard" { };
 
-      port = lib.mkOption {
-        type = lib.types.port;
-        description = "The port to listen on";
-        default = 3000;
-        example = 3001;
+      authPasswordFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = ''
+          Path to a file containing the password used for HTTP basic
+          authentication.
+
+          This is preferred over setting
+          `services.fail2ban-dashboard.settings.auth-password` directly,
+          since that would leave the password world-readable in the Nix
+          store.
+        '';
+      };
+
+      settings = lib.mkOption {
+        default = { };
+        description = ''
+          Configuration for fail2ban-dashboard, written to a TOML
+          configuration file. Refer to the upstream documentation for the
+          available options:
+          <https://github.com/webishdev/fail2ban-dashboard#configuration-file>.
+        '';
+        example = {
+          address = ":5000";
+          metrics = true;
+        };
+        type = lib.types.submodule {
+          freeformType = settingsFormat.type;
+
+          options = {
+            address = lib.mkOption {
+              type = lib.types.str;
+              default = "127.0.0.1:3000";
+              example = ":5000";
+              description = "Address to serve the dashboard on.";
+            };
+
+            auth-user = lib.mkOption {
+              type = lib.types.str;
+              default = "";
+              example = "admin";
+              description = ''
+                Username for HTTP basic authentication. Leave empty to
+                disable basic authentication.
+              '';
+            };
+
+            metrics = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = "Whether to expose a Prometheus metrics endpoint.";
+            };
+
+            metrics-address = lib.mkOption {
+              type = lib.types.str;
+              default = "127.0.0.1:9100";
+              description = "Address to expose the metrics endpoint on.";
+            };
+          };
+        };
       };
     };
   };
