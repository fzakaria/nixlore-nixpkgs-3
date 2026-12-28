From: "matthieu-db" <170411151+matthieu-db@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/acme: pass environmentFile to account registration service
Date: Mon, 28 Dec 2026 16:26:06 +0000
Message-ID: <608557.patch.06594184df7d@nixpkgs.nixlore.dev>
In-Reply-To: <608557@nixpkgs.nixlore.dev>
References: <608557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608557/commits/06594184df7db8967a4563721a567a70ab3ebb8b
X-GitHub-Login: matthieu-db
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When registering an account with an ACME CA that needs EAB, lego will run without environment variables that it needs in order to function. It then fails with: `registration: could not complete registration: server requires External Account Binding (EAB)`. Passing it to the setup service fixes that.
---
 nixos/modules/security/acme/default.nix | 28 +++++++++++++++++--------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 62e6df64f2ee..5a18daf6c0ec 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -78,7 +78,12 @@ let
 
   accounts = lib.concatMapAttrs (name: conf: {
     ${mkAccountHash conf.server conf} = {
-      inherit (conf) accountKeyType server email;
+      inherit (conf)
+        accountKeyType
+        server
+        email
+        environmentFile
+        ;
     };
   }) cfg.certs;
 
@@ -1331,14 +1336,19 @@ in
               after = [ "acme-setup.service" ];
               description = "Ensure ACME account ${account}";
               path = [ pkgs.lego ];
-              serviceConfig = commonServiceConfig // {
-                StateDirectory = [
-                  "acme/.lego/accounts/${account}"
-                ];
-                BindPaths = [
-                  "${accountDirRoot}${account}:/tmp/accounts"
-                ];
-              };
+              serviceConfig =
+                commonServiceConfig
+                // {
+                  StateDirectory = [
+                    "acme/.lego/accounts/${account}"
+                  ];
+                  BindPaths = [
+                    "${accountDirRoot}${account}:/tmp/accounts"
+                  ];
+                }
+                // lib.optionalAttrs (conf.environmentFile != null) {
+                  EnvironmentFile = conf.environmentFile;
+                };
               script = ''
                 ${lib.optionalString cfg.defaults.enableDebugLogs "set -x"}
                 set -euo pipefail
