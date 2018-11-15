From: =?utf-8?q?Rafael_Garc=C3=ADa_Gallego?= <rafael.garcia.gallego@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestion by @Mic92
Date: Thu, 15 Nov 2018 16:40:41 +0000
Message-ID: <50411.patch.45f1e3f0e4b9@nixpkgs.nixlore.dev>
In-Reply-To: <50411@nixpkgs.nixlore.dev>
References: <50411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50411/commits/45f1e3f0e4b9249eb614a9d6a61bcd21b5e3f783
X-GitHub-Login: rafaelgg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/selfoss.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/selfoss.nix b/nixos/modules/services/web-apps/selfoss.nix
index 3fcbf8f3ef73..7b0ce8a8d03f 100644
--- a/nixos/modules/services/web-apps/selfoss.nix
+++ b/nixos/modules/services/web-apps/selfoss.nix
@@ -11,7 +11,7 @@ let
   selfoss-config =
   let
     db_type = cfg.database.type;
-    default_port = if (db_type == "mysql") then "3306" else "5342";
+    default_port = if (db_type == "mysql") then 3306 else 5342;
   in
   pkgs.writeText "selfoss-config.ini" ''
     [globals]
@@ -21,8 +21,8 @@ let
       db_database=${cfg.database.name}
       db_username=${cfg.database.user}
       db_password=${cfg.database.password}
-      db_port=${if (cfg.database.port != null) then (toString cfg.database.port)
-                    else default_port}
+      db_port=${toString (if (cfg.database.port != null) then cfg.database.port
+                    else default_port)}
     ''
     }
     ${cfg.extraConfig}
