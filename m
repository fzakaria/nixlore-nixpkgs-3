From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/61] nixos/gitea: update to new PostgreSQL interface
Date: Tue, 10 Apr 2018 18:24:19 +0000
Message-ID: <38698.patch.224ca9fb755a@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/224ca9fb755abd9ef609324520f4313cf71f3f2b
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 nixos/modules/services/misc/gitea.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index a222325579fe..6fb85d0ccb10 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -5,7 +5,10 @@ with lib;
 let
   cfg = config.services.gitea;
   gitea = cfg.package;
+
   pg = config.services.postgresql;
+  pgbin = if (pg.package != null) then pg.package else pg.packages.postgresql;
+
   usePostgresql = cfg.database.type == "postgres";
   configFile = pkgs.writeText "app.ini" ''
     APP_NAME = ${cfg.appName}
@@ -308,9 +311,9 @@ in
           echo "CREATE ROLE ${cfg.database.user}
                   WITH ENCRYPTED PASSWORD '$(head -n1 ${cfg.database.passwordFile})'
                   NOCREATEDB NOCREATEROLE LOGIN"   |
-            ${pkgs.sudo}/bin/sudo -u ${pg.superUser} ${pg.package}/bin/psql
+            ${pkgs.sudo}/bin/sudo -u ${pg.superUser} ${pgbin}/bin/psql
           ${pkgs.sudo}/bin/sudo -u ${pg.superUser} \
-            ${pg.package}/bin/createdb             \
+            ${pgbin}/bin/createdb                  \
             --owner=${cfg.database.user}           \
             --encoding=UTF8                        \
             --lc-collate=C                         \
