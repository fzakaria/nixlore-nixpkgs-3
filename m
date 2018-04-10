From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/61] nixos/matrix-synapse: use new postgres module API
Date: Tue, 10 Apr 2018 18:24:21 +0000
Message-ID: <38698.patch.075f1b7d83bf@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/075f1b7d83bf30da1c14867aa78d61e758a542e8
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 nixos/modules/services/misc/matrix-synapse.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
index 18e13f6ac030..d4fbb901d6e9 100644
--- a/nixos/modules/services/misc/matrix-synapse.nix
+++ b/nixos/modules/services/misc/matrix-synapse.nix
@@ -5,6 +5,11 @@ with lib;
 let
   cfg = config.services.matrix-synapse;
   pg = config.services.postgresql;
+
+  pgBinaryDir = if (config.services.postgresql.package != null)
+    then config.services.postgresql.package
+    else config.services.postgresql.packages.postgresql;
+
   usePostgresql = cfg.database_type == "psycopg2";
   logConfigFile = pkgs.writeText "log_config.yaml" cfg.logConfig;
   mkResource = r: ''{names: ${builtins.toJSON r.names}, compress: ${boolToString r.compress}}'';
@@ -663,14 +668,14 @@ in {
       '' + optionalString (usePostgresql && cfg.create_local_database) ''
         if ! test -e "${cfg.dataDir}/db-created"; then
           ${pkgs.sudo}/bin/sudo -u ${pg.superUser} \
-            ${pg.package}/bin/createuser \
+            ${pgBinaryDir}/bin/createuser \
             --login \
             --no-createdb \
             --no-createrole \
             --encrypted \
             ${cfg.database_user}
           ${pkgs.sudo}/bin/sudo -u ${pg.superUser} \
-            ${pg.package}/bin/createdb \
+            ${pgBinaryDir}/bin/createdb \
             --owner=${cfg.database_user} \
             --encoding=UTF8 \
             --lc-collate=C \
