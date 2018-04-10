From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/61] postgresql: introduce the deprecated, readOnly and invisible postgresqlPackage option
Date: Tue, 10 Apr 2018 18:24:31 +0000
Message-ID: <38698.patch.a1d18b73a338@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/a1d18b73a3388f6a2f0275adb8bf337f1aa2336d
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option is used in modules that need to refer to the selected
PostgreSQL package. Without this option these modules need to
duplicate some conditional logic which is error-prone.

This option should be removed when the deprecated
config.services.postgresql.package is removed.
---
 nixos/modules/services/backup/bacula.nix      |  4 ++--
 .../continuous-integration/hydra/default.nix  |  6 +++--
 .../modules/services/databases/postgresql.nix | 24 ++++++++++++++-----
 nixos/modules/services/misc/gammu-smsd.nix    |  2 +-
 nixos/modules/services/misc/gitea.nix         |  5 ++--
 nixos/modules/services/misc/gitlab.nix        | 18 ++++++--------
 .../modules/services/misc/matrix-synapse.nix  |  8 ++-----
 .../services/monitoring/zabbix-server.nix     | 12 ++++++----
 .../modules/services/web-apps/mattermost.nix  | 11 +++++----
 .../services/web-apps/restya-board.nix        | 13 +++++-----
 nixos/modules/services/web-apps/tt-rss.nix    |  8 ++++---
 .../web-servers/apache-httpd/owncloud.nix     |  2 +-
 nixos/modules/services/web-servers/hydron.nix | 12 +++++-----
 nixos/modules/services/web-servers/meguca.nix |  8 +++----
 14 files changed, 72 insertions(+), 61 deletions(-)

diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
index a0565ca26204..a4a1f6532ff2 100644
--- a/nixos/modules/services/backup/bacula.nix
+++ b/nixos/modules/services/backup/bacula.nix
@@ -370,8 +370,8 @@ in {
       serviceConfig.ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
       preStart = ''
         if ! test -e "${libDir}/db-created"; then
-            ${pkgs.postgresql}/bin/createuser --no-superuser --no-createdb --no-createrole bacula
-            #${pkgs.postgresql}/bin/createdb --owner bacula bacula
+            ${config.services.postgresql.postgresqlPackage}/bin/createuser --no-superuser --no-createdb --no-createrole bacula
+            #${config.services.postgresql.postgresqlPackage}/bin/createdb --owner bacula bacula
 
             # populate DB
             ${pkgs.bacula}/etc/create_bacula_database postgresql
diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index c7fe4eeeab99..4fb4a54e9230 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -6,6 +6,8 @@ let
 
   cfg = config.services.hydra;
 
+  pg = config.services.postgresql;
+
   baseDir = "/var/lib/hydra";
 
   hydraConf = pkgs.writeScript "hydra.conf" cfg.extraConfig;
@@ -271,8 +273,8 @@ in
 
           ${optionalString haveLocalDB ''
             if ! [ -e ${baseDir}/.db-created ]; then
-              ${pkgs.sudo}/bin/sudo -u ${config.services.postgresql.superUser} ${config.services.postgresql.package}/bin/createuser hydra
-              ${pkgs.sudo}/bin/sudo -u ${config.services.postgresql.superUser} ${config.services.postgresql.package}/bin/createdb -O hydra hydra
+              ${pkgs.sudo}/bin/sudo -u ${pg.superUser} ${pg.postgresqlPackage}/bin/createuser hydra
+              ${pkgs.sudo}/bin/sudo -u ${pg.superUser} ${pg.postgresqlPackage}/bin/createdb -O hydra hydra
               touch ${baseDir}/.db-created
             fi
           ''}
diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 59196f1811a3..2566ba7c7626 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -15,10 +15,7 @@ let
     let ps = import ../../../../pkgs/servers/sql/postgresql/packages.nix { inherit pkgs lib; };
     in ps.withPackages pg plugins;
 
-  postgresqlPackage = if (cfg.package != null) then cfg.package else
-    cfg.packages.postgresql;
-
-  postgresql = postgresqlAndPlugins postgresqlPackage;
+  postgresql = postgresqlAndPlugins cfg.postgresqlPackage;
 
   # The main PostgreSQL configuration file.
   configFile = pkgs.writeText "postgresql.conf"
@@ -81,6 +78,21 @@ in
         '';
       };
 
+      postgresqlPackage = mkOption {
+        type = types.package;
+        default =
+          if cfg.package != null
+          then cfg.package
+          else cfg.packages.postgresql;
+        readOnly = true;
+        visible = false;
+        description = ''
+          A deprecated, read-only and invisible option that refers to the
+          selected PostgreSQL package. This should be removed at the same time
+          that the deprecated config.services.postgresql.package option is removed.
+        '';
+      };
+
       port = mkOption {
         type = types.int;
         default = 5432;
@@ -242,7 +254,7 @@ in
             else pkgs.postgresql94Packages);
 
     services.postgresql.dataDir =
-      mkDefault (if versionAtLeast config.system.stateVersion "17.09" then "/var/lib/postgresql/${postgresqlPackage.psqlSchema}"
+      mkDefault (if versionAtLeast config.system.stateVersion "17.09" then "/var/lib/postgresql/${cfg.postgresqlPackage.psqlSchema}"
                  else "/var/db/postgresql");
 
     services.postgresql.authentication = mkAfter
@@ -318,7 +330,7 @@ in
             # receiving systemd's SIGINT.
             TimeoutSec = 120;
 
-            Type = if versionAtLeast postgresqlPackage.psqlSchema "9.6" then "notify" else "simple";
+            Type = if versionAtLeast cfg.postgresqlPackage.psqlSchema "9.6" then "notify" else "simple";
           };
 
         # Wait for PostgreSQL to be ready to accept connections.
diff --git a/nixos/modules/services/misc/gammu-smsd.nix b/nixos/modules/services/misc/gammu-smsd.nix
index 3057d7fd1a09..72c3ba43be36 100644
--- a/nixos/modules/services/misc/gammu-smsd.nix
+++ b/nixos/modules/services/misc/gammu-smsd.nix
@@ -232,7 +232,7 @@ in {
         ''
       + (let execPsql = extraArgs: concatStringsSep " " [
           (optionalString (sql.password != null) "PGPASSWORD=${sql.password}")
-          "${config.services.postgresql.package}/bin/psql"
+          "${config.services.postgresql.postgresqlPackage}/bin/psql"
           (optionalString (sql.host != null) "-h ${sql.host}")
           (optionalString (sql.user != null) "-U ${sql.user}")
           "$extraArgs"
diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 6fb85d0ccb10..61981cde64cf 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -7,7 +7,6 @@ let
   gitea = cfg.package;
 
   pg = config.services.postgresql;
-  pgbin = if (pg.package != null) then pg.package else pg.packages.postgresql;
 
   usePostgresql = cfg.database.type == "postgres";
   configFile = pkgs.writeText "app.ini" ''
@@ -311,9 +310,9 @@ in
           echo "CREATE ROLE ${cfg.database.user}
                   WITH ENCRYPTED PASSWORD '$(head -n1 ${cfg.database.passwordFile})'
                   NOCREATEDB NOCREATEROLE LOGIN"   |
-            ${pkgs.sudo}/bin/sudo -u ${pg.superUser} ${pgbin}/bin/psql
+            ${pkgs.sudo}/bin/sudo -u ${pg.superUser} ${pg.postgresqlPackage}/bin/psql
           ${pkgs.sudo}/bin/sudo -u ${pg.superUser} \
-            ${pgbin}/bin/createdb                  \
+            ${pg.postgresqlPackage}/bin/createdb   \
             --owner=${cfg.database.user}           \
             --encoding=UTF8                        \
             --lc-collate=C                         \
diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index d591aaf8d185..b4bbd22822f4 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -12,11 +12,7 @@ let
   gitlabSocket = "${cfg.statePath}/tmp/sockets/gitlab.socket";
   gitalySocket = "${cfg.statePath}/tmp/sockets/gitaly.socket";
   pathUrlQuote = url: replaceStrings ["/"] ["%2F"] url;
-  pgSuperUser = config.services.postgresql.superUser;
-
-  pgBinaryDir = if (config.services.postgresql.package != null)
-    then config.services.postgresql.package
-    else config.services.postgresql.packages.postgresql;
+  pg = config.services.postgresql;
 
   databaseYml = ''
     production:
@@ -166,7 +162,7 @@ let
       makeWrapper ${cfg.packages.gitlab.rubyEnv}/bin/rake $out/bin/gitlab-rake \
           ${concatStrings (mapAttrsToList (name: value: "--set ${name} '${value}' ") gitlabEnv)} \
           --set GITLAB_CONFIG_PATH '${cfg.statePath}/config' \
-          --set PATH '${lib.makeBinPath [ pkgs.nodejs pkgs.gzip pkgs.git pkgs.gnutar pgBinaryDir ]}:$PATH' \
+          --set PATH '${lib.makeBinPath [ pkgs.nodejs pkgs.gzip pkgs.git pkgs.gnutar pg.postgresqlPackage ]}:$PATH' \
           --set RAKEOPT '-f ${cfg.packages.gitlab}/share/gitlab/Rakefile' \
           --run 'cd ${cfg.packages.gitlab}/share/gitlab'
      '';
@@ -469,7 +465,7 @@ in {
       partOf = [ "gitlab.service" ];
       environment = gitlabEnv;
       path = with pkgs; [
-        pgBinaryDir
+        pg.postgresqlPackage
         gitAndTools.git
         ruby
         openssh
@@ -545,7 +541,7 @@ in {
       wantedBy = [ "multi-user.target" ];
       environment = gitlabEnv;
       path = with pkgs; [
-        pgBinaryDir
+        pg.postgresqlPackage
         gitAndTools.git
         openssh
         nodejs
@@ -612,13 +608,13 @@ in {
 
         if [ "${cfg.databaseHost}" = "127.0.0.1" ]; then
           if ! test -e "${cfg.statePath}/db-created"; then
-            ${pkgs.sudo}/bin/sudo -u ${pgSuperUser} psql postgres -c "CREATE ROLE ${cfg.databaseUsername} WITH LOGIN NOCREATEDB NOCREATEROLE ENCRYPTED PASSWORD '${cfg.databasePassword}'"
-            ${pkgs.sudo}/bin/sudo -u ${pgSuperUser} ${pgBinaryDir}/bin/createdb --owner ${cfg.databaseUsername} ${cfg.databaseName}
+            ${pkgs.sudo}/bin/sudo -u ${pg.superUser} psql postgres -c "CREATE ROLE ${cfg.databaseUsername} WITH LOGIN NOCREATEDB NOCREATEROLE ENCRYPTED PASSWORD '${cfg.databasePassword}'"
+            ${pkgs.sudo}/bin/sudo -u ${pg.superUser} createdb --owner ${cfg.databaseUsername} ${cfg.databaseName}
             touch "${cfg.statePath}/db-created"
           fi
 
           # enable required pg_trgm extension for gitlab
-          ${pkgs.sudo}/bin/sudo -u ${pgSuperUser} psql ${cfg.databaseName} -c "CREATE EXTENSION IF NOT EXISTS pg_trgm"
+          ${pkgs.sudo}/bin/sudo -u ${pg.superUser} psql ${cfg.databaseName} -c "CREATE EXTENSION IF NOT EXISTS pg_trgm"
         fi
 
         # Always do the db migrations just to be sure the database is up-to-date
diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
index d4fbb901d6e9..373814e11377 100644
--- a/nixos/modules/services/misc/matrix-synapse.nix
+++ b/nixos/modules/services/misc/matrix-synapse.nix
@@ -6,10 +6,6 @@ let
   cfg = config.services.matrix-synapse;
   pg = config.services.postgresql;
 
-  pgBinaryDir = if (config.services.postgresql.package != null)
-    then config.services.postgresql.package
-    else config.services.postgresql.packages.postgresql;
-
   usePostgresql = cfg.database_type == "psycopg2";
   logConfigFile = pkgs.writeText "log_config.yaml" cfg.logConfig;
   mkResource = r: ''{names: ${builtins.toJSON r.names}, compress: ${boolToString r.compress}}'';
@@ -668,14 +664,14 @@ in {
       '' + optionalString (usePostgresql && cfg.create_local_database) ''
         if ! test -e "${cfg.dataDir}/db-created"; then
           ${pkgs.sudo}/bin/sudo -u ${pg.superUser} \
-            ${pgBinaryDir}/bin/createuser \
+            ${pg.postgresqlPackage}/bin/createuser \
             --login \
             --no-createdb \
             --no-createrole \
             --encrypted \
             ${cfg.database_user}
           ${pkgs.sudo}/bin/sudo -u ${pg.superUser} \
-            ${pgBinaryDir}/bin/createdb \
+            ${pg.postgresqlPackage}/bin/createdb \
             --owner=${cfg.database_user} \
             --encoding=UTF8 \
             --lc-collate=C \
diff --git a/nixos/modules/services/monitoring/zabbix-server.nix b/nixos/modules/services/monitoring/zabbix-server.nix
index 5f9fc12832fc..bd27e35d3c6b 100644
--- a/nixos/modules/services/monitoring/zabbix-server.nix
+++ b/nixos/modules/services/monitoring/zabbix-server.nix
@@ -7,6 +7,8 @@ let
 
   cfg = config.services.zabbixServer;
 
+  pg = config.services.postgresql;
+
   stateDir = "/var/run/zabbix";
 
   logDir = "/var/log/zabbix";
@@ -103,11 +105,11 @@ in
             chown zabbix ${stateDir} ${logDir} ${libDir}
 
             if ! test -e "${libDir}/db-created"; then
-                ${pkgs.su}/bin/su -s "$SHELL" ${config.services.postgresql.superUser} -c '${pkgs.postgresql}/bin/createuser --no-superuser --no-createdb --no-createrole zabbix' || true
-                ${pkgs.su}/bin/su -s "$SHELL" ${config.services.postgresql.superUser} -c '${pkgs.postgresql}/bin/createdb --owner zabbix zabbix' || true
-                cat ${pkgs.zabbix.server}/share/zabbix/db/schema/postgresql.sql | ${pkgs.su}/bin/su -s "$SHELL" zabbix -c '${pkgs.postgresql}/bin/psql zabbix'
-                cat ${pkgs.zabbix.server}/share/zabbix/db/data/images_pgsql.sql | ${pkgs.su}/bin/su -s "$SHELL" zabbix -c '${pkgs.postgresql}/bin/psql zabbix'
-                cat ${pkgs.zabbix.server}/share/zabbix/db/data/data.sql | ${pkgs.su}/bin/su -s "$SHELL" zabbix -c '${pkgs.postgresql}/bin/psql zabbix'
+                ${pkgs.su}/bin/su -s "$SHELL" ${pg.superUser} -c '${pg.postgresqlPackage}/bin/createuser --no-superuser --no-createdb --no-createrole zabbix' || true
+                ${pkgs.su}/bin/su -s "$SHELL" ${pg.superUser} -c '${pg.postgresqlPackage}/bin/createdb --owner zabbix zabbix' || true
+                cat ${pkgs.zabbix.server}/share/zabbix/db/schema/postgresql.sql | ${pkgs.su}/bin/su -s "$SHELL" zabbix -c '${pg.postgresqlPackage}/bin/psql zabbix'
+                cat ${pkgs.zabbix.server}/share/zabbix/db/data/images_pgsql.sql | ${pkgs.su}/bin/su -s "$SHELL" zabbix -c '${pg.postgresqlPackage}/bin/psql zabbix'
+                cat ${pkgs.zabbix.server}/share/zabbix/db/data/data.sql | ${pkgs.su}/bin/su -s "$SHELL" zabbix -c '${pg.postgresqlPackage}/bin/psql zabbix'
                 touch "${libDir}/db-created"
             fi
           '';
diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
index 8c7fc4056adc..50a0dac7e711 100644
--- a/nixos/modules/services/web-apps/mattermost.nix
+++ b/nixos/modules/services/web-apps/mattermost.nix
@@ -6,6 +6,8 @@ let
 
   cfg = config.services.mattermost;
 
+  pg = config.services.postgresql;
+
   defaultConfig = builtins.fromJSON (readFile "${pkgs.mattermost}/config/config.json");
 
   mattermostConf = foldl recursiveUpdate defaultConfig
@@ -184,11 +186,11 @@ in
           fi
         '' + lib.optionalString cfg.localDatabaseCreate ''
           if ! test -e "${cfg.statePath}/.db-created"; then
-            ${pkgs.sudo}/bin/sudo -u ${config.services.postgresql.superUser} \
-              ${config.services.postgresql.package}/bin/psql postgres -c \
+            ${pkgs.sudo}/bin/sudo -u ${pg.superUser} \
+              ${pg.postgresqlPackage}/bin/psql postgres -c \
                 "CREATE ROLE ${cfg.localDatabaseUser} WITH LOGIN NOCREATEDB NOCREATEROLE ENCRYPTED PASSWORD '${cfg.localDatabasePassword}'"
-            ${pkgs.sudo}/bin/sudo -u ${config.services.postgresql.superUser} \
-              ${config.services.postgresql.package}/bin/createdb \
+            ${pkgs.sudo}/bin/sudo -u ${pg.superUser} \
+              ${pg.postgresqlPackage}/bin/createdb \
                 --owner ${cfg.localDatabaseUser} ${cfg.localDatabaseName}
             touch ${cfg.statePath}/.db-created
           fi
@@ -227,4 +229,3 @@ in
     })
   ];
 }
-
diff --git a/nixos/modules/services/web-apps/restya-board.nix b/nixos/modules/services/web-apps/restya-board.nix
index bc6689bdb271..4c493253ba6c 100644
--- a/nixos/modules/services/web-apps/restya-board.nix
+++ b/nixos/modules/services/web-apps/restya-board.nix
@@ -10,6 +10,8 @@ with lib;
 let
   cfg = config.services.restya-board;
 
+  pg = config.services.postgresql;
+
   runDir = "/run/restya-board";
 
   poolName = "restya-board";
@@ -312,16 +314,16 @@ in
 
         ${optionalString (isNull cfg.database.host) ''
           if ! [ -e "${cfg.dataDir}/.db-initialized" ]; then
-            ${pkgs.sudo}/bin/sudo -u ${config.services.postgresql.superUser} \
-              ${config.services.postgresql.package}/bin/psql -U ${config.services.postgresql.superUser} \
+            ${pkgs.sudo}/bin/sudo -u ${pg.superUser} \
+              ${pg.postgresqlPackage}/bin/psql -U ${pg.superUser} \
               -c "CREATE USER ${cfg.database.user} WITH ENCRYPTED PASSWORD 'restya'"
 
-            ${pkgs.sudo}/bin/sudo -u ${config.services.postgresql.superUser} \
-              ${config.services.postgresql.package}/bin/psql -U ${config.services.postgresql.superUser} \
+            ${pkgs.sudo}/bin/sudo -u ${pg.superUser} \
+              ${pg.postgresqlPackage}/bin/psql -U ${pg.superUser} \
               -c "CREATE DATABASE ${cfg.database.name} OWNER ${cfg.database.user} ENCODING 'UTF8' TEMPLATE template0"
 
             ${pkgs.sudo}/bin/sudo -u ${cfg.user} \
-              ${config.services.postgresql.package}/bin/psql -U ${cfg.database.user} \
+              ${pg.postgresqlPackage}/bin/psql -U ${cfg.database.user} \
               -d ${cfg.database.name} -f "${runDir}/sql/restyaboard_with_empty_data.sql"
 
             touch "${cfg.dataDir}/.db-initialized"
@@ -381,4 +383,3 @@ in
   };
 
 }
-
diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
index 2b171aa1b2b2..f37dc9af26db 100644
--- a/nixos/modules/services/web-apps/tt-rss.nix
+++ b/nixos/modules/services/web-apps/tt-rss.nix
@@ -4,6 +4,8 @@ with lib;
 let
   cfg = config.services.tt-rss;
 
+  pg = config.services.postgresql;
+
   configVersion = 26;
 
   cacheDir = "cache";
@@ -528,7 +530,7 @@ let
           callSql = e:
               if cfg.database.type == "pgsql" then ''
                   ${optionalString (cfg.database.password != null) "PGPASSWORD=${cfg.database.password}"} \
-                  ${pkgs.sudo}/bin/sudo -u ${cfg.user} ${config.services.postgresql.package}/bin/psql \
+                  ${pkgs.sudo}/bin/sudo -u ${cfg.user} ${pg.postgresqlPackage}/bin/psql \
                     -U ${cfg.database.user} \
                     ${optionalString (cfg.database.host != null) "-h ${cfg.database.host} --port ${toString dbPort}"} \
                     -c '${e}' \
@@ -565,8 +567,8 @@ let
         + (optionalString (cfg.database.type == "pgsql") ''
           ${optionalString (cfg.database.host == null && cfg.database.password == null) ''
             if ! [ -e ${cfg.root}/.db-created ]; then
-              ${pkgs.sudo}/bin/sudo -u ${config.services.postgresql.superUser} ${config.services.postgresql.package}/bin/createuser ${cfg.database.user}
-              ${pkgs.sudo}/bin/sudo -u ${config.services.postgresql.superUser} ${config.services.postgresql.package}/bin/createdb -O ${cfg.database.user} ${cfg.database.name}
+              ${pkgs.sudo}/bin/sudo -u ${pg.superUser} ${pg.postgresqlPackage}/bin/createuser ${cfg.database.user}
+              ${pkgs.sudo}/bin/sudo -u ${pg.superUser} ${pg.postgresqlPackage}/bin/createdb -O ${cfg.database.user} ${cfg.database.name}
               touch ${cfg.root}/.db-created
             fi
           ''}
diff --git a/nixos/modules/services/web-servers/apache-httpd/owncloud.nix b/nixos/modules/services/web-servers/apache-httpd/owncloud.nix
index 6345a9a56935..b81a084892e1 100644
--- a/nixos/modules/services/web-servers/apache-httpd/owncloud.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/owncloud.nix
@@ -332,7 +332,7 @@ let
     'logtimezone' => '${tz}',
   '';
 
-  postgresql = serverInfo.fullConfig.services.postgresql.package;
+  postgresql = serverInfo.fullConfig.services.postgresql.postgresqlPackage;
 
   setupDb = pkgs.writeScript "setup-owncloud-db" ''
     #!${pkgs.runtimeShell}
diff --git a/nixos/modules/services/web-servers/hydron.nix b/nixos/modules/services/web-servers/hydron.nix
index ed63230bc784..c1c3a41a2eea 100644
--- a/nixos/modules/services/web-servers/hydron.nix
+++ b/nixos/modules/services/web-servers/hydron.nix
@@ -2,7 +2,7 @@
 
 let
   cfg = config.services.hydron;
-  postgres = config.services.postgresql;
+  pg = config.services.postgresql;
 in with lib; {
   options.services.hydron = {
     enable = mkEnableOption "hydron";
@@ -105,11 +105,11 @@ in with lib; {
         chown -R hydron:hydron ${escapeShellArg cfg.dataDir}
 
         # Ensure the database is correct or create it
-        ${pkgs.sudo}/bin/sudo -u ${postgres.superUser} ${postgres.package}/bin/createuser \
+        ${pkgs.sudo}/bin/sudo -u ${pg.superUser} ${pg.postgresqlPackage}/bin/createuser \
           -SDR hydron || true
-        ${pkgs.sudo}/bin/sudo -u ${postgres.superUser} ${postgres.package}/bin/createdb \
+        ${pkgs.sudo}/bin/sudo -u ${pg.superUser} ${pg.postgresqlPackage}/bin/createdb \
           -T template0 -E UTF8 -O hydron hydron || true
-        ${pkgs.sudo}/bin/sudo -u hydron ${postgres.package}/bin/psql \
+        ${pkgs.sudo}/bin/sudo -u hydron ${pg.postgresqlPackage}/bin/psql \
           -c "ALTER ROLE hydron WITH PASSWORD '$(cat ${escapeShellArg cfg.passwordFile})';" || true
       '';
 
@@ -139,7 +139,7 @@ in with lib; {
       description = "Automatically import paths into hydron and possibly fetch tags";
       after = [ "network.target" "hydron.service" ];
       wantedBy = [ "timers.target" ];
-      
+
       timerConfig = {
         Persistent = true;
         OnCalendar = cfg.interval;
@@ -148,7 +148,7 @@ in with lib; {
 
     users = {
       groups.hydron.gid = config.ids.gids.hydron;
-      
+
       users.hydron = {
         description = "hydron server service user";
         home = cfg.dataDir;
diff --git a/nixos/modules/services/web-servers/meguca.nix b/nixos/modules/services/web-servers/meguca.nix
index 11aebcb91d88..6db66edf66a9 100644
--- a/nixos/modules/services/web-servers/meguca.nix
+++ b/nixos/modules/services/web-servers/meguca.nix
@@ -2,7 +2,7 @@
 
 let
   cfg = config.services.meguca;
-  postgres = config.services.postgresql;
+  pg = config.services.postgresql;
 in with lib; {
   options.services.meguca = {
     enable = mkEnableOption "meguca";
@@ -108,11 +108,11 @@ in with lib; {
         chown -R meguca:meguca ${escapeShellArg cfg.dataDir}
 
         # Ensure the database is correct or create it
-        ${pkgs.sudo}/bin/sudo -u ${postgres.superUser} ${postgres.package}/bin/createuser \
+        ${pkgs.sudo}/bin/sudo -u ${pg.superUser} ${pg.postgresqlPackage}/bin/createuser \
           -SDR meguca || true
-        ${pkgs.sudo}/bin/sudo -u ${postgres.superUser} ${postgres.package}/bin/createdb \
+        ${pkgs.sudo}/bin/sudo -u ${pg.superUser} ${pg.postgresqlPackage}/bin/createdb \
           -T template0 -E UTF8 -O meguca meguca || true
-        ${pkgs.sudo}/bin/sudo -u meguca ${postgres.package}/bin/psql \
+        ${pkgs.sudo}/bin/sudo -u meguca ${pg.postgresqlPackage}/bin/psql \
           -c "ALTER ROLE meguca WITH PASSWORD '$(cat ${escapeShellArg cfg.passwordFile})';" || true
       '';
 
