From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/mysql: loosen mariadb check
Date: Sun, 01 Mar 2020 13:09:45 +0000
Message-ID: <81432.patch.8f4ce15b38d0@nixpkgs.nixlore.dev>
In-Reply-To: <81432@nixpkgs.nixlore.dev>
References: <81432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81432/commits/8f4ce15b38d0c44843fea2c70c39f085883908a2
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mysql.nix | 248 ++++++++++-----------
 1 file changed, 123 insertions(+), 125 deletions(-)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index ebb5ea0f05f3..bbb08867b7de 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -367,138 +367,136 @@ in
       wantedBy = [ "multi-user.target" ];
     };
 
-    systemd.services.mysql = let
-      hasNotify = (cfg.package == pkgs.mariadb);
-    in {
-        description = "MySQL Server";
+    systemd.services.mysql = {
+      description = "MySQL Server";
 
-        after = [ "network.target" ];
-        wantedBy = [ "mysql.target" ];
-        partOf = [ "mysql.target" ];
-
-        restartTriggers = [ cfg.configFile ];
-
-        unitConfig.RequiresMountsFor = "${cfg.dataDir}";
+      after = [ "network.target" ];
+      wantedBy = [ "mysql.target" ];
+      partOf = [ "mysql.target" ];
 
-        path = [
-          # Needed for the mysql_install_db command in the preStart script
-          # which calls the hostname command.
-          pkgs.nettools
-        ];
+      restartTriggers = [ cfg.configFile ];
 
-        preStart = if isMariaDB then ''
-          if ! test -e ${cfg.dataDir}/mysql; then
-            ${mysql}/bin/mysql_install_db --defaults-file=/etc/my.cnf ${mysqldOptions}
-            touch ${cfg.dataDir}/mysql_init
-          fi
-        '' else ''
-          if ! test -e ${cfg.dataDir}/mysql; then
-            ${mysql}/bin/mysqld --defaults-file=/etc/my.cnf ${mysqldOptions} --initialize-insecure
-            touch ${cfg.dataDir}/mysql_init
-          fi
-        '';
+      unitConfig.RequiresMountsFor = "${cfg.dataDir}";
 
-        serviceConfig = mkMerge [
-          commonServiceConfig
-          {
-            Type = if hasNotify then "notify" else "simple";
-            Restart = "on-abort";
-            RestartSec = "5s";
-            User = cfg.user;
-            Group = "mysql";
-            RuntimeDirectory = "mysqld";
-            RuntimeDirectoryMode = "0755";
-            # Access write directories
-            ReadWritePaths = [ cfg.dataDir ];
-
-            # The last two environment variables are used for starting Galera clusters
-            ExecStart = "${mysql}/bin/mysqld --defaults-file=/etc/my.cnf ${mysqldOptions} $_WSREP_NEW_CLUSTER $_WSREP_START_POSITION";
-            ExecStartPost =
-              let
-                setupScript = pkgs.writeScript "mysql-setup" ''
-                  #!${pkgs.runtimeShell} -e
-
-                  ${optionalString (!hasNotify) ''
-                    # Wait until the MySQL server is available for use
-                    count=0
-                    while [ ! -e /run/mysqld/mysqld.sock ]
-                    do
-                        if [ $count -eq 30 ]
-                        then
-                            echo "Tried 30 times, giving up..."
-                            exit 1
-                        fi
-
-                        echo "MySQL daemon not yet started. Waiting for 1 second..."
-                        count=$((count++))
-                        sleep 1
-                    done
-                  ''}
-
-                  if [ -f ${cfg.dataDir}/mysql_init ]
-                  then
-                      ${concatMapStrings (database: ''
-                        # Create initial databases
-                        if ! test -e "${cfg.dataDir}/${database.name}"; then
-                            echo "Creating initial database: ${database.name}"
-                            ( echo 'create database `${database.name}`;'
-
-                              ${optionalString (database.schema != null) ''
-                              echo 'use `${database.name}`;'
-
-                              # TODO: this silently falls through if database.schema does not exist,
-                              # we should catch this somehow and exit, but can't do it here because we're in a subshell.
-                              if [ -f "${database.schema}" ]
-                              then
-                                  cat ${database.schema}
-                              elif [ -d "${database.schema}" ]
-                              then
-                                  cat ${database.schema}/mysql-databases/*.sql
-                              fi
-                              ''}
-                            ) | ${mysql}/bin/mysql -u root -N
-                        fi
-                      '') cfg.initialDatabases}
-
-                      ${optionalString (cfg.replication.role == "master")
-                        ''
-                          # Set up the replication master
-
-                          ( echo "use mysql;"
-                            echo "CREATE USER '${cfg.replication.masterUser}'@'${cfg.replication.slaveHost}' IDENTIFIED WITH mysql_native_password;"
-                            echo "SET PASSWORD FOR '${cfg.replication.masterUser}'@'${cfg.replication.slaveHost}' = PASSWORD('${cfg.replication.masterPassword}');"
-                            echo "GRANT REPLICATION SLAVE ON *.* TO '${cfg.replication.masterUser}'@'${cfg.replication.slaveHost}';"
-                          ) | ${mysql}/bin/mysql -u root -N
-                        ''}
+      path = [
+        # Needed for the mysql_install_db command in the preStart script
+        # which calls the hostname command.
+        pkgs.nettools
+      ];
 
-                      ${optionalString (cfg.replication.role == "slave")
-                        ''
-                          # Set up the replication slave
+      preStart = if isMariaDB then ''
+        if ! test -e ${cfg.dataDir}/mysql; then
+          ${mysql}/bin/mysql_install_db --defaults-file=/etc/my.cnf ${mysqldOptions}
+          touch ${cfg.dataDir}/mysql_init
+        fi
+      '' else ''
+        if ! test -e ${cfg.dataDir}/mysql; then
+          ${mysql}/bin/mysqld --defaults-file=/etc/my.cnf ${mysqldOptions} --initialize-insecure
+          touch ${cfg.dataDir}/mysql_init
+        fi
+      '';
 
-                          ( echo "stop slave;"
-                            echo "change master to master_host='${cfg.replication.masterHost}', master_user='${cfg.replication.masterUser}', master_password='${cfg.replication.masterPassword}';"
-                            echo "start slave;"
+      serviceConfig = mkMerge [
+        commonServiceConfig
+        {
+          Type = if isMariaDB then "notify" else "simple";
+          Restart = "on-abort";
+          RestartSec = "5s";
+          User = cfg.user;
+          Group = "mysql";
+          RuntimeDirectory = "mysqld";
+          RuntimeDirectoryMode = "0755";
+          # Access write directories
+          ReadWritePaths = [ cfg.dataDir ];
+
+          # The last two environment variables are used for starting Galera clusters
+          ExecStart = "${mysql}/bin/mysqld --defaults-file=/etc/my.cnf ${mysqldOptions} $_WSREP_NEW_CLUSTER $_WSREP_START_POSITION";
+          ExecStartPost =
+            let
+              setupScript = pkgs.writeScript "mysql-setup" ''
+                #!${pkgs.runtimeShell} -e
+
+                ${optionalString (!isMariaDB) ''
+                  # Wait until the MySQL server is available for use
+                  count=0
+                  while [ ! -e /run/mysqld/mysqld.sock ]
+                  do
+                      if [ $count -eq 30 ]
+                      then
+                          echo "Tried 30 times, giving up..."
+                          exit 1
+                      fi
+
+                      echo "MySQL daemon not yet started. Waiting for 1 second..."
+                      count=$((count++))
+                      sleep 1
+                  done
+                ''}
+
+                if [ -f ${cfg.dataDir}/mysql_init ]
+                then
+                    ${concatMapStrings (database: ''
+                      # Create initial databases
+                      if ! test -e "${cfg.dataDir}/${database.name}"; then
+                          echo "Creating initial database: ${database.name}"
+                          ( echo 'create database `${database.name}`;'
+
+                            ${optionalString (database.schema != null) ''
+                            echo 'use `${database.name}`;'
+
+                            # TODO: this silently falls through if database.schema does not exist,
+                            # we should catch this somehow and exit, but can't do it here because we're in a subshell.
+                            if [ -f "${database.schema}" ]
+                            then
+                                cat ${database.schema}
+                            elif [ -d "${database.schema}" ]
+                            then
+                                cat ${database.schema}/mysql-databases/*.sql
+                            fi
+                            ''}
                           ) | ${mysql}/bin/mysql -u root -N
-                        ''}
-
-                      ${optionalString (cfg.initialScript != null)
-                        ''
-                          # Execute initial script
-                          # using toString to avoid copying the file to nix store if given as path instead of string,
-                          # as it might contain credentials
-                          cat ${toString cfg.initialScript} | ${mysql}/bin/mysql -u root -N
-                        ''}
-
-                      rm ${cfg.dataDir}/mysql_init
-                  fi
-                '';
-              in
-                # ensureDatbases & ensureUsers depends on this script being run as root
-                # when the user has secured their mysql install
-                "+${setupScript}";
-          }
-        ];
-      };
+                      fi
+                    '') cfg.initialDatabases}
+
+                    ${optionalString (cfg.replication.role == "master")
+                      ''
+                        # Set up the replication master
+
+                        ( echo "use mysql;"
+                          echo "CREATE USER '${cfg.replication.masterUser}'@'${cfg.replication.slaveHost}' IDENTIFIED WITH mysql_native_password;"
+                          echo "SET PASSWORD FOR '${cfg.replication.masterUser}'@'${cfg.replication.slaveHost}' = PASSWORD('${cfg.replication.masterPassword}');"
+                          echo "GRANT REPLICATION SLAVE ON *.* TO '${cfg.replication.masterUser}'@'${cfg.replication.slaveHost}';"
+                        ) | ${mysql}/bin/mysql -u root -N
+                      ''}
+
+                    ${optionalString (cfg.replication.role == "slave")
+                      ''
+                        # Set up the replication slave
+
+                        ( echo "stop slave;"
+                          echo "change master to master_host='${cfg.replication.masterHost}', master_user='${cfg.replication.masterUser}', master_password='${cfg.replication.masterPassword}';"
+                          echo "start slave;"
+                        ) | ${mysql}/bin/mysql -u root -N
+                      ''}
+
+                    ${optionalString (cfg.initialScript != null)
+                      ''
+                        # Execute initial script
+                        # using toString to avoid copying the file to nix store if given as path instead of string,
+                        # as it might contain credentials
+                        cat ${toString cfg.initialScript} | ${mysql}/bin/mysql -u root -N
+                      ''}
+
+                    rm ${cfg.dataDir}/mysql_init
+                fi
+              '';
+            in
+              # ensureDatbases & ensureUsers depends on this script being run as root
+              # when the user has secured their mysql install
+              "+${setupScript}";
+        }
+      ];
+    };
 
     systemd.services.mysql-init = {
       description = "MySQL database and user provisioning";
