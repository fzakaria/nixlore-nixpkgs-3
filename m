From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/81] nixos/firefly-iii: serialize boolean settings for Laravel
Date: Sat, 26 Dec 2026 17:02:12 +0000
Message-ID: <607698.patch.bd4bd53070a0@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/bd4bd53070a0090b13664c6172b60f8dd2e44964
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix booleans otherwise become "1" and "" when constructing shell variables.
Serialize them as "true" and "false" in Firefly III and its data importer
so Laravel preserves their boolean types. In particular, the importer must
not interpret VERIFY_TLS_SECURITY = true as a certificate path.

Check both boolean values in each application's cached PHP configuration
in the existing VM tests.

Fixes #559385

Assisted-by: Codex (GPT-6 Astra)
Assisted-by: Codex (GPT-6)
---
 .../web-apps/firefly-iii-data-importer.nix    |  4 +++-
 .../modules/services/web-apps/firefly-iii.nix |  4 +++-
 nixos/tests/firefly-iii-data-importer.nix     | 24 +++++++++++++++----
 nixos/tests/firefly-iii.nix                   | 11 +++++++++
 4 files changed, 36 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
index 5aca08767930..e829d0b580d1 100644
--- a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
+++ b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
@@ -19,7 +19,9 @@ let
   env-file-values = lib.attrsets.mapAttrs' (
     n: v: lib.attrsets.nameValuePair (lib.strings.removeSuffix "_FILE" n) v
   ) (lib.attrsets.filterAttrs (n: v: lib.strings.hasSuffix "_FILE" n) cfg.settings);
-  env-nonfile-values = lib.attrsets.filterAttrs (n: v: !lib.strings.hasSuffix "_FILE" n) cfg.settings;
+  env-nonfile-values = lib.attrsets.mapAttrs (
+    _: v: if builtins.isBool v then lib.boolToString v else v
+  ) (lib.attrsets.filterAttrs (n: v: !lib.strings.hasSuffix "_FILE" n) cfg.settings);
 
   data-importer-maintenance = pkgs.writeShellScript "data-importer-maintenance.sh" ''
     set -a
diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
index 8348baec6279..80cfc05222da 100644
--- a/nixos/modules/services/web-apps/firefly-iii.nix
+++ b/nixos/modules/services/web-apps/firefly-iii.nix
@@ -19,7 +19,9 @@ let
   env-file-values = lib.attrsets.mapAttrs' (
     n: v: lib.attrsets.nameValuePair (lib.strings.removeSuffix "_FILE" n) v
   ) (lib.attrsets.filterAttrs (n: v: lib.strings.hasSuffix "_FILE" n) cfg.settings);
-  env-nonfile-values = lib.attrsets.filterAttrs (n: v: !lib.strings.hasSuffix "_FILE" n) cfg.settings;
+  env-nonfile-values = lib.attrsets.mapAttrs (
+    _: v: if builtins.isBool v then lib.boolToString v else v
+  ) (lib.attrsets.filterAttrs (n: v: !lib.strings.hasSuffix "_FILE" n) cfg.settings);
 
   firefly-iii-maintenance = pkgs.writeShellScript "firefly-iii-maintenance.sh" ''
     set -a
diff --git a/nixos/tests/firefly-iii-data-importer.nix b/nixos/tests/firefly-iii-data-importer.nix
index a068ff2d025e..043b555e80c9 100644
--- a/nixos/tests/firefly-iii-data-importer.nix
+++ b/nixos/tests/firefly-iii-data-importer.nix
@@ -15,13 +15,27 @@
         settings = {
           LOG_CHANNEL = "stdout";
           USE_CACHE = true;
+          VERIFY_TLS_SECURITY = true;
+          IGNORE_DUPLICATE_ERRORS = false;
         };
       };
     };
 
-  testScript = ''
-    dataImporter.wait_for_unit("phpfpm-firefly-iii-data-importer.service")
-    dataImporter.wait_for_unit("nginx.service")
-    dataImporter.succeed("curl -fvvv -Ls http://localhost/token | grep 'Firefly III Data Import Tool'")
-  '';
+  testScript =
+    { nodes, ... }:
+    let
+      cfg = nodes.dataImporter.services.firefly-iii-data-importer;
+    in
+    ''
+      dataImporter.wait_for_unit("phpfpm-firefly-iii-data-importer.service")
+      dataImporter.wait_for_unit("nginx.service")
+      dataImporter.succeed("""
+        ${cfg.package.phpPackage}/bin/php -r '
+          $config = require "${cfg.dataDir}/cache/config.php";
+          exit($config["importer"]["connection"]["verify"] === true
+            && $config["importer"]["ignore_duplicate_errors"] === false ? 0 : 1);
+        '
+      """)
+      dataImporter.succeed("curl -fvvv -Ls http://localhost/token | grep 'Firefly III Data Import Tool'")
+    '';
 }
diff --git a/nixos/tests/firefly-iii.nix b/nixos/tests/firefly-iii.nix
index 679ca304b617..a9efd55ad05f 100644
--- a/nixos/tests/firefly-iii.nix
+++ b/nixos/tests/firefly-iii.nix
@@ -24,6 +24,8 @@ in
           APP_KEY_FILE = "/etc/firefly-iii-appkey";
           LOG_CHANNEL = "stdout";
           SITE_OWNER = "mail@example.com";
+          APP_DEBUG = false;
+          SEND_ERROR_MESSAGE = true;
         };
       };
     };
@@ -101,7 +103,9 @@ in
     };
 
   testScript =
+    { nodes, ... }:
     let
+      cfg = nodes.fireflySqlite.services.firefly-iii;
       checkCron = node: ''
         ${node}.succeed(
             "curl -fsS -c /tmp/jar -b /tmp/jar -o /tmp/register.html http://localhost/register",
@@ -122,6 +126,13 @@ in
     ''
       fireflySqlite.wait_for_unit("phpfpm-firefly-iii.service")
       fireflySqlite.wait_for_unit("nginx.service")
+      fireflySqlite.succeed("""
+        ${cfg.package.phpPackage}/bin/php -r '
+          $config = require "${cfg.dataDir}/cache/config.php";
+          exit($config["app"]["debug"] === false
+            && $config["firefly"]["send_error_message"] === true ? 0 : 1);
+        '
+      """)
       fireflySqlite.succeed("curl -fvvv -Ls http://localhost/ | grep 'Firefly III'")
       fireflySqlite.succeed("curl -fvvv -Ls http://localhost/build/manifest.json")
       ${checkCron "fireflySqlite"}
