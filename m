From: "Peter Feigl" <peter.feigl@jku.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixing indentation
Date: Tue, 24 Mar 2015 07:55:46 +0000
Message-ID: <6962.patch.69b18fc4b634@nixpkgs.nixlore.dev>
In-Reply-To: <6962@nixpkgs.nixlore.dev>
References: <6962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6962/commits/69b18fc4b634b1d7c4347d13d0c4f380ecaa2519
X-GitHub-Login: ecraven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-servers/apache-httpd/moodle.nix       | 54 +++++++++----------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/moodle.nix b/nixos/modules/services/web-servers/apache-httpd/moodle.nix
index 0eeed1312e58..84c8281ecd8d 100644
--- a/nixos/modules/services/web-servers/apache-httpd/moodle.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/moodle.nix
@@ -16,34 +16,34 @@ let
   '';
 
   moodleConfig = pkgs.writeText "config.php"
-    ''<?php
-unset($CFG);
-global $CFG;
-$CFG = new stdClass();
-$CFG->dbtype    = '${config.dbType}';
-$CFG->dblibrary = 'native';
-$CFG->dbhost    = '${config.dbHost}';
-$CFG->dbname    = '${config.dbName}';
-$CFG->dbuser    = '${config.dbUser}';
-$CFG->dbpass    = '${config.dbPassword}';
-$CFG->prefix    = '${config.dbPrefix}';
-$CFG->dboptions = array(
-    'dbpersist' => false,
-    'dbsocket'  => false,
-    'dbport'    => "${config.dbPort}",
-);
-$CFG->wwwroot   = '${config.wwwRoot}';
-$CFG->dataroot  = '${config.dataRoot}';
-$CFG->directorypermissions = 02777;
-$CFG->admin = 'admin';
-${optionalString (config.debug.noEmailEver == true) ''
-$CFG->noemailever = true;
-''}
-
-${config.extraConfig}
-require_once(dirname(__FILE__) . '/lib/setup.php'); // Do not edit
+    ''
+      <?php
+      unset($CFG);
+      global $CFG;
+      $CFG = new stdClass();
+      $CFG->dbtype    = '${config.dbType}';
+      $CFG->dblibrary = 'native';
+      $CFG->dbhost    = '${config.dbHost}';
+      $CFG->dbname    = '${config.dbName}';
+      $CFG->dbuser    = '${config.dbUser}';
+      $CFG->dbpass    = '${config.dbPassword}';
+      $CFG->prefix    = '${config.dbPrefix}';
+      $CFG->dboptions = array(
+          'dbpersist' => false,
+          'dbsocket'  => false,
+          'dbport'    => "${config.dbPort}",
+      );
+      $CFG->wwwroot   = '${config.wwwRoot}';
+      $CFG->dataroot  = '${config.dataRoot}';
+      $CFG->directorypermissions = 02777;
+      $CFG->admin = 'admin';
+      ${optionalString (config.debug.noEmailEver == true) ''
+        $CFG->noemailever = true;
+      ''}
+
+      ${config.extraConfig}
+      require_once(dirname(__FILE__) . '/lib/setup.php'); // Do not edit
     '';
-
   # Unpack Moodle and put the config file in its root directory.
   moodleRoot = pkgs.stdenv.mkDerivation rec {
     name= "moodle-2.8.5";
