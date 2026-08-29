From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/sillytavern: support declarative extensions
Date: Sat, 29 Aug 2026 04:41:15 +0000
Message-ID: <557603.patch.3f09799bd575@nixpkgs.nixlore.dev>
In-Reply-To: <557603@nixpkgs.nixlore.dev>
References: <557603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557603/commits/3f09799bd575a44b57331f3530d2a4702e3bc3ea
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could use BindReadOnlyPaths instead in this case, but the source dir
will be read-only anyway so it does not make much difference.
---
 .../modules/services/web-apps/sillytavern.nix | 48 ++++++++++++++++---
 1 file changed, 41 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/sillytavern.nix b/nixos/modules/services/web-apps/sillytavern.nix
index 5a4765347c79..64e646214ee4 100644
--- a/nixos/modules/services/web-apps/sillytavern.nix
+++ b/nixos/modules/services/web-apps/sillytavern.nix
@@ -43,6 +43,28 @@ in
         '';
       };
 
+      extensions = lib.mkOption {
+        type = lib.types.attrsOf lib.types.pathInStore;
+        default = { };
+        example = lib.literalExpression ''
+          {
+            MyExtension = pkgs.fetchFromGitHub {
+              owner = "";
+              repo = "MyExtension";
+              # ...
+            };
+          }
+        '';
+        description = ''
+          Attrset of extension names to extension paths, for declaratively
+          managing extensions. Ad-hoc extension management via the web UI will
+          no longer function if this is non-empty.
+
+          The name will be used as the extension directory name, and should
+          match the basename of the Git repository URL's pathname.
+        '';
+      };
+
       port = lib.mkOption {
         type = lib.types.nullOr lib.types.port;
         default = null;
@@ -119,9 +141,19 @@ in
         Group = cfg.group;
         Restart = "always";
         StateDirectory = "SillyTavern";
-        BindPaths = [
-          "%S/SillyTavern/extensions:${cfg.package}/lib/node_modules/sillytavern/public/scripts/extensions/third-party"
-        ];
+        BindPaths =
+          let
+            extensionsPath =
+              if cfg.extensions == { } then
+                "%S/SillyTavern/extensions"
+              else
+                pkgs.linkFarm "sillytavern-extensions" (
+                  lib.mapAttrsToList (name: path: { inherit name path; }) cfg.extensions
+                );
+          in
+          [
+            "${extensionsPath}:${cfg.package}/lib/node_modules/sillytavern/public/scripts/extensions/third-party"
+          ];
 
         # Security hardening
         CapabilityBoundingSet = [ "" ];
@@ -154,15 +186,17 @@ in
         mode = "0700";
         inherit (cfg) user group;
       };
-      "/var/lib/SillyTavern/extensions".d = {
-        mode = "0700";
-        inherit (cfg) user group;
-      };
       "/var/lib/SillyTavern/config.yaml"."L+" = {
         mode = "0600";
         argument = cfg.configFile;
         inherit (cfg) user group;
       };
+    }
+    // lib.optionalAttrs (cfg.extensions == { }) {
+      "/var/lib/SillyTavern/extensions".d = {
+        mode = "0700";
+        inherit (cfg) user group;
+      };
     };
   };
 }
