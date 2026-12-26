From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firefly-iii: serialize boolean settings for Laravel
Date: Sat, 26 Dec 2026 15:52:49 +0000
Message-ID: <607683.patch.5723411740d1@nixpkgs.nixlore.dev>
In-Reply-To: <607683@nixpkgs.nixlore.dev>
References: <607683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607683/commits/5723411740d1ba886ac58be977d0cd3fbe11eb37
X-GitHub-Login: nixpkgs-ci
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
(cherry picked from commit bd4bd53070a0090b13664c6172b60f8dd2e44964)
---
 .../web-apps/firefly-iii-data-importer.nix    |  4 +++-
 .../modules/services/web-apps/firefly-iii.nix |  4 +++-
 nixos/tests/firefly-iii-data-importer.nix     | 24 +++++++++++++++----
 nixos/tests/firefly-iii.nix                   | 11 +++++++++
 4 files changed, 36 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
index ed2e9933e809..08ff155ad22f 100644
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
index 2e992c340db4..127ee75a0172 100644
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
index 99438346c7f8..e76495a782e2 100644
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
