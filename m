From: "Austin Eschweiler" <austin.eschweiler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pocket-id: add assertions/warnings for v3 upgrade
Date: Fri, 11 Dec 2026 18:59:35 +0000
Message-ID: <600960.patch.ad67506c903c@nixpkgs.nixlore.dev>
In-Reply-To: <600960@nixpkgs.nixlore.dev>
References: <600960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600960/commits/ad67506c903cd6a63343b417b7ce6138dcca13b0
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/pocket-id.nix | 65 ++++++++++++++-----
 1 file changed, 48 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/security/pocket-id.nix b/nixos/modules/services/security/pocket-id.nix
index b86e982e25c1..3d228bfd057b 100644
--- a/nixos/modules/services/security/pocket-id.nix
+++ b/nixos/modules/services/security/pocket-id.nix
@@ -147,8 +147,8 @@ in
   };
 
   config = mkIf cfg.enable {
-    assertions = (
-      map
+    assertions =
+      (concatMap
         (
           # Converted to assert 2026-01-08
           setting: {
@@ -168,7 +168,23 @@ in
           "SQLITE_DB_PATH"
           "INTERNAL_BACKEND_URL"
         ]
-    );
+      )
+      ++ (concatMap
+        (
+          # Added 2026-12-17
+          setting: {
+            assertion = !(cfg.settings ? "${setting}");
+            message = ''
+              `services.pocket-id.settings.${setting}` has been replaced.
+              See [v3 migration guide](https://pocket-id.org/docs/setup/upgrade-to-v3).
+            '';
+          })
+        [
+          "AUTO_CREATE_OIDC_CLIENT_SECRET"
+          "EMAIL_VERIFICATION_ENABLED"
+          "EMAIL_ONE_TIME_ACCESS_AS_UNAUTHENTICATED_ENABLED"
+        ]
+      );
 
     warnings =
       (concatMap
@@ -185,21 +201,36 @@ in
           "LDAP_BIND_PASSWORD"
         ]
       )
-      ++ (concatMap
-        (
-          # Added 2026-01-08
-          setting:
-          optional (cfg.settings ? "${setting}") ''
-            `services.pocket-id.settings.${setting}` is deprecated.
-            See [v2 migration guide](https://pocket-id.org/docs/setup/major-releases/migrate-v2).
-          ''
+      ++ (
+        concatMap
+          (
+            # Added 2026-01-08
+            setting:
+            optional (cfg.settings ? "${setting}") ''
+              `services.pocket-id.settings.${setting}` is deprecated.
+              See [v2 migration guide](https://pocket-id.org/docs/setup/major-releases/migrate-v2).
+            ''
+          )
+          [
+            "DB_PROVIDER"
+            "KEYS_PATH"
+            "KEYS_STORAGE"
+            "LDAP_ATTRIBUTE_ADMIN_GROUP"
+          ]
+        ++ (concatMap
+          (
+            # Added 2026-12-17
+            setting:
+            optional (cfg.settings ? "${setting}") ''
+              `services.pocket-id.settings.${setting}` is deprecated.
+              See [v3 migration guide](https://pocket-id.org/docs/setup/upgrade-to-v3).
+            ''
+          )
+          [
+            "ACCENT_COLOR"
+            "EMAIL_ONE_TIME_ACCESS_AS_ADMIN_ENABLED"
+          ]
         )
-        [
-          "DB_PROVIDER"
-          "KEYS_PATH"
-          "KEYS_STORAGE"
-          "LDAP_ATTRIBUTE_ADMIN_GROUP"
-        ]
       );
 
     systemd.tmpfiles.rules = [
