From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] simplified proposal
Date: Mon, 29 Jan 2018 14:42:26 +0000
Message-ID: <34388.patch.cbdc86d1684f@nixpkgs.nixlore.dev>
In-Reply-To: <34388@nixpkgs.nixlore.dev>
References: <34388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34388/commits/cbdc86d1684fb9d309084869eb3db3b726d7c131
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme.nix | 40 +++++++++++++--------------------
 1 file changed, 16 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
index 86e0be267d2c..191b5d977f28 100644
--- a/nixos/modules/security/acme.nix
+++ b/nixos/modules/security/acme.nix
@@ -52,34 +52,26 @@ let
         '';
       };
 
-      systemd = mkOption {
-        description = "submodule example";
+      services = mkOption {
+        description = "associated systemd services to perform actions over";
         default = {};
-        type = with types; submodule {
+        example = literalExample ''
+          {
+            postfix.action = "restart";
+            dovecot.action = "reload";
+          };
+        '';
+        type = types.attrsOf (types.submodule {
           options = {
-
-            reload = mkOption {
-              type = types.listOf types.str;
-              default = [];
-              example = [ "postfix.service" ];
-              description = ''
-                A list of systemd services which are `reloaded` after certificates are re-issued.
-                A service is only `reloaded` once, even when mentioned serveral times in this list.
-                It is not reloaded if it is also listed in the `systemd.restart` list, then it is only restarted.
-              '';
-            };
-            
-            restart = mkOption {
-              type = types.listOf types.str;
-              default = [];
-              example = [ "postfix.service" ];
+            action = mkOption {
+              type = enum [ "restart" "reload" ];
+              default = null;
               description = ''
-                A list of systemd services which are `restarted` after certificates are re-issued.
-                A service is only `restarted` once, even when mentioned serveral times in this list.
+                An action to execute on systemd services after certificates are re-issues.
               '';
             };
           };
-        };
+        });
       };
 
       postRun = mkOption {
@@ -225,8 +217,8 @@ in
           servicesLists = mapAttrsToList certToServices cfg.certs;
           certToServices = cert: data:
               let
-                restartJobs = lib.unique data.systemd.restart;
-                reloadJobs = lib.subtractLists restartJobs (lib.unique data.systemd.reload);
+                restartJobs = lib.attrNames (lib.filterAttrs (k: v: v.action == "restart") data.services);
+                reloadJobs = lib.attrNames (lib.filterAttrs (k: v: v.action == "reload") data.services);
                 cpath = "${cfg.directory}/${cert}";
                 rights = if data.allowKeysForGroup then "750" else "700";
                 cmdline = [ "-v" "-d" data.domain "--default_root" data.webroot "--valid_min" cfg.validMin "--tos_sha256" cfg.tosHash ]
