From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/pocket-id: drop v1 migration assertions
Date: Sat, 19 Dec 2026 17:42:52 +0000
Message-ID: <604741.patch.0e6855fcffbe@nixpkgs.nixlore.dev>
In-Reply-To: <604741@nixpkgs.nixlore.dev>
References: <604741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604741/commits/0e6855fcffbe03bb19902a122c8f2a888ce0b263
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/pocket-id.nix | 21 -------------------
 1 file changed, 21 deletions(-)

diff --git a/nixos/modules/services/security/pocket-id.nix b/nixos/modules/services/security/pocket-id.nix
index 5d2c961175db..7af0b24ca3b2 100644
--- a/nixos/modules/services/security/pocket-id.nix
+++ b/nixos/modules/services/security/pocket-id.nix
@@ -149,27 +149,6 @@ in
   config = mkIf cfg.enable {
     assertions =
       (map
-        (
-          # Converted to assert 2026-01-08
-          setting: {
-            assertion = !(cfg.settings ? "${setting}");
-            message = ''
-              `services.pocket-id.settings.${setting}` is deprecated.
-              See [v1 migration guide](https://pocket-id.org/docs/setup/major-releases/migrate-v1).
-            '';
-          })
-        [
-          "PUBLIC_APP_URL"
-          "PUBLIC_UI_CONFIG_DISABLED"
-          "CADDY_DISABLED"
-          "CADDY_PORT"
-          "BACKEND_PORT"
-          "POSTGRES_CONNECTION_STRING"
-          "SQLITE_DB_PATH"
-          "INTERNAL_BACKEND_URL"
-        ]
-      )
-      ++ (map
         (
           # Added 2026-01-08, converted to assert 2026-12-19
           setting: {
