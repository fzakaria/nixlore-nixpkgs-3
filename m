From: =?utf-8?q?Rafael_Garc=C3=ADa_Gallego?= <rafael.garcia.gallego@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] selfoss: fix port in service config
Date: Thu, 15 Nov 2018 16:40:40 +0000
Message-ID: <50411.patch.c145e818b085@nixpkgs.nixlore.dev>
In-Reply-To: <50411@nixpkgs.nixlore.dev>
References: <50411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50411/commits/c145e818b085ef0530e33d08dd00cdd84bca4cf4
X-GitHub-Login: rafaelgg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/selfoss.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/selfoss.nix b/nixos/modules/services/web-apps/selfoss.nix
index 5571f77334cc..3fcbf8f3ef73 100644
--- a/nixos/modules/services/web-apps/selfoss.nix
+++ b/nixos/modules/services/web-apps/selfoss.nix
@@ -11,7 +11,7 @@ let
   selfoss-config =
   let
     db_type = cfg.database.type;
-    default_port = if (db_type == "mysql") then 3306 else 5342;
+    default_port = if (db_type == "mysql") then "3306" else "5342";
   in
   pkgs.writeText "selfoss-config.ini" ''
     [globals]
@@ -21,7 +21,7 @@ let
       db_database=${cfg.database.name}
       db_username=${cfg.database.user}
       db_password=${cfg.database.password}
-      db_port=${if (cfg.database.port != null) then cfg.database.port
+      db_port=${if (cfg.database.port != null) then (toString cfg.database.port)
                     else default_port}
     ''
     }
