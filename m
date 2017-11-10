From: "Tom Macdonald" <ravloony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix activation scripts
Date: Fri, 10 Nov 2017 10:17:09 +0000
Message-ID: <31475.patch.d8d306ce08a8@nixpkgs.nixlore.dev>
In-Reply-To: <31475@nixpkgs.nixlore.dev>
References: <31475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31475/commits/d8d306ce08a89f474a5c6746d8afd034c01cd867
X-GitHub-Login: ravloony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/staytus.nix | 44 +++++++++++--------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/monitoring/staytus.nix b/nixos/modules/services/monitoring/staytus.nix
index 0d4ae596d166..e39e7ff879d1 100644
--- a/nixos/modules/services/monitoring/staytus.nix
+++ b/nixos/modules/services/monitoring/staytus.nix
@@ -253,6 +253,16 @@ in {
       }];
     };
 
+    system.activationScripts = {
+      staytus = {
+        text = ''
+          mkdir -p ${cfg.stateDir}
+          mkdir -p ${runDir}
+        '';
+        deps = [];
+      };
+    };
+
     systemd.services.staytusjobs = {
       after = [ "network.target" "mysql.service" ];
       wantedBy = [ "multi-user.target" ];
@@ -262,10 +272,7 @@ in {
         config.services.mysql.package
       ];
       preStart = ''
-        chown -R staytus:staytus ${cfg.stateDir}
-        chmod -R 755 ${cfg.stateDir}
-
-        rm -rf ${runDir}
+        rm -rf ${runDir}/*
         mkdir -p ${runDir}/pids
 
         cp -Rv ${package}/share/staytus/* ${runDir}
@@ -274,6 +281,9 @@ in {
         rm -rf ${runDir}/log
         ln -sf ${cfg.stateDir}/log ${runDir}/log
 
+        chown -R ${cfg.username}:${cfg.group} ${cfg.stateDir}
+        chmod -R 755 ${cfg.stateDir}
+
         echo "Symlinking generated configs"
         echo "ln -sf ${pkgs.writeText "database.yml" databaseYml} ${runDir}/database.yml"
         ln -sf ${pkgs.writeText "database.yml" databaseYml} ${runDir}/config/database.yml
@@ -291,25 +301,23 @@ in {
           fi
         fi
 
-        if test -e "${cfg.stateDir}/db-drop"; then
-          echo "Reseting database"
-          ${staytus-rake}/bin/staytus-rake db:environment:set db:reset DISABLE_DATABASE_ENVIRONMENT_CHECK=1
-          rm -f "${cfg.stateDir}/db-drop"
-        fi
-
-        echo "Migrating database"
-        ${staytus-rake}/bin/staytus-rake db:migrate
-
-        chown -R staytus:staytus ${runDir}
-        chmod -R 755 ${runDir}
-
         echo "Copying themes"
         for theme in ${concatStringsSep " " (mapAttrsToList unpackTheme cfg.themes)}; do
           ln -fs $theme/* ${runDir}/content/themes/
         done
 
-        echo "Compiling assets"
-        ${staytus-rake}/bin/staytus-rake assets:precompile
+        chown -R ${cfg.username}:${cfg.group} ${runDir}
+        chmod -R 755 ${runDir}
+
+        echo "Preparing database and files"
+        if ! test -e "${cfg.stateDir}/staytus-installed"; then
+          ${staytus-rake}/bin/staytus-rake staytus:build staytus:install
+          touch "${cfg.stateDir}/staytus-installed"
+          chown ${cfg.username}:${cfg.group} "${cfg.stateDir}/staytus-installed"
+        else
+          ${staytus-rake}/bin/staytus-rake staytus:build staytus:upgrade
+        fi
+
       '';
 
       serviceConfig = {
