From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/almir: option for url prefix & minor changes
Date: Sat, 03 Jan 2015 19:07:09 +0000
Message-ID: <5554.patch.cdfe5b103a3a@nixpkgs.nixlore.dev>
In-Reply-To: <5554@nixpkgs.nixlore.dev>
References: <5554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5554/commits/cdfe5b103a3aaf773c5fb62bfca6a264c27bbec3
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/almir.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/almir.nix b/nixos/modules/services/backup/almir.nix
index ec39a997028a..cfb76cf71684 100644
--- a/nixos/modules/services/backup/almir.nix
+++ b/nixos/modules/services/backup/almir.nix
@@ -34,11 +34,16 @@ sqlalchemy.url = ${cfg.sqlalchemy_engine_url}
 timezone = ${cfg.timezone}
 bconsole_config = ${bconsoleconf}
 
+filter-with = proxy-prefix
+
 [server:main]
 use = egg:waitress#main
 host = 127.0.0.1
 port = ${toString cfg.port}
 
+[filter:proxy-prefix]
+use = egg:PasteDeploy#prefix
+prefix = ${cfg.prefix}
 
 # Begin logging configuration
 
@@ -101,7 +106,17 @@ in {
         '';
       };
 
+      prefix = mkOption {
+	default = "/";
+	example = "/almir";
+	type = types.str;
+	description = ''
+	  Url prefix for Almir web server.
+	'';
+      };
+
       timezone = mkOption {
+	default = config.time.timeZone;
 	description = ''
          Timezone as specified in https://en.wikipedia.org/wiki/List_of_tz_database_time_zones
         '';
@@ -151,11 +166,11 @@ in {
 
   config = mkIf cfg.enable {
     systemd.services.almir = {
-      after = [ "network.target" "postgresql.service" ];
+      after = [ "network.target" "postgresql.service" "bacula-dir.service" ];
       description = "Almir web app";
       wantedBy = [ "multi-user.target" ];
       path = [ pkgs.pythonPackages.almir ];
-      environment.PYTHONPATH = "${pkgs.pythonPackages.almir}/lib/${pkgs.pythonPackages.python.libPrefix}/site-packages";
+      environment.PYTHONPATH = "${pkgs.pythonPackages.almir}/lib/${pkgs.pythonPackages.python.libPrefix}/site-packages:${pkgs.pythonPackages.paste_deploy}/lib/${pkgs.pythonPackages.python.libPrefix}/site-packages";
       serviceConfig.ExecStart = "${pkgs.pythonPackages.pyramid}/bin/pserve ${productionini}";
     };
 
