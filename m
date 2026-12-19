From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/pocket-id: convert v2 migration warnings to assertions
Date: Sat, 19 Dec 2026 17:42:51 +0000
Message-ID: <604741.patch.4994aae8bf94@nixpkgs.nixlore.dev>
In-Reply-To: <604741@nixpkgs.nixlore.dev>
References: <604741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604741/commits/4994aae8bf94a2ff42dbcfe6f5995547117729e5
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/pocket-id.nix | 58 +++++++++----------
 1 file changed, 29 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/services/security/pocket-id.nix b/nixos/modules/services/security/pocket-id.nix
index e9c9ca690bbc..8bc25d31b9bb 100644
--- a/nixos/modules/services/security/pocket-id.nix
+++ b/nixos/modules/services/security/pocket-id.nix
@@ -169,6 +169,23 @@ in
           "INTERNAL_BACKEND_URL"
         ]
       )
+      ++ (map
+        (
+          # Added 2026-01-08, converted to assert 2026-12-19
+          setting: {
+            assertion = !(cfg.settings ? "${setting}");
+            message = ''
+              `services.pocket-id.settings.${setting}` is deprecated.
+              See [v2 migration guide](https://pocket-id.org/docs/setup/major-releases/migrate-v2).
+            '';
+          })
+        [
+          "DB_PROVIDER"
+          "KEYS_PATH"
+          "KEYS_STORAGE"
+          "LDAP_ATTRIBUTE_ADMIN_GROUP"
+        ]
+      )
       ++ (map
         (
           # Added 2026-12-17
@@ -201,36 +218,19 @@ in
           "LDAP_BIND_PASSWORD"
         ]
       )
-      ++ (
-        concatMap
-          (
-            # Added 2026-01-08
-            setting:
-            optional (cfg.settings ? "${setting}") ''
-              `services.pocket-id.settings.${setting}` is deprecated.
-              See [v2 migration guide](https://pocket-id.org/docs/setup/major-releases/migrate-v2).
-            ''
-          )
-          [
-            "DB_PROVIDER"
-            "KEYS_PATH"
-            "KEYS_STORAGE"
-            "LDAP_ATTRIBUTE_ADMIN_GROUP"
-          ]
-        ++ (concatMap
-          (
-            # Added 2026-12-17
-            setting:
-            optional (cfg.settings ? "${setting}") ''
-              `services.pocket-id.settings.${setting}` is deprecated.
-              See [v3 migration guide](https://pocket-id.org/docs/setup/upgrade-to-v3).
-            ''
-          )
-          [
-            "ACCENT_COLOR"
-            "EMAIL_ONE_TIME_ACCESS_AS_ADMIN_ENABLED"
-          ]
+      ++ (concatMap
+        (
+          # Added 2026-12-17
+          setting:
+          optional (cfg.settings ? "${setting}") ''
+            `services.pocket-id.settings.${setting}` is deprecated.
+            See [v3 migration guide](https://pocket-id.org/docs/setup/upgrade-to-v3).
+          ''
         )
+        [
+          "ACCENT_COLOR"
+          "EMAIL_ONE_TIME_ACCESS_AS_ADMIN_ENABLED"
+        ]
       );
 
     systemd.tmpfiles.rules = [
