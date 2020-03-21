From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fixup! filesender: init at 2.15
Date: Sat, 21 Mar 2020 13:19:51 +0000
Message-ID: <83077.patch.61a2a6c41161@nixpkgs.nixlore.dev>
In-Reply-To: <83077@nixpkgs.nixlore.dev>
References: <83077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83077/commits/61a2a6c41161af15ee44a5cb244dbf1d2ffe60d9
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/filesender/default.nix           | 25 ---------
 .../web-apps/filesender/config_dir.patch      | 56 +++++++++++++++++++
 pkgs/servers/web-apps/filesender/default.nix  | 33 +++++++++++
 3 files changed, 89 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/servers/filesender/default.nix
 create mode 100644 pkgs/servers/web-apps/filesender/config_dir.patch
 create mode 100644 pkgs/servers/web-apps/filesender/default.nix

diff --git a/pkgs/servers/filesender/default.nix b/pkgs/servers/filesender/default.nix
deleted file mode 100644
index 34b06ae26c2d..000000000000
--- a/pkgs/servers/filesender/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, fetchFromGitHub }:
-
-stdenv.mkDerivation rec {
-  pname = "filesender";
-  version = "2.15";
-
-  src = fetchFromGitHub {
-    owner = "filesender";
-    repo = pname;
-    rev = "master-filesender-${version}";
-    sha256 = "0b53rv5i44cqc94im15ampigj9s5p0i3yzq7gqxkxfw6d5l688bp";
-  };
-
-  installPhase = ''
-    mkdir -p $out/
-    cp -R . $out/
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Web application for sending large files to other users";
-    homepage = "https://filesender.org/";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ jluttine ];
-  };
-}
diff --git a/pkgs/servers/web-apps/filesender/config_dir.patch b/pkgs/servers/web-apps/filesender/config_dir.patch
new file mode 100644
index 000000000000..ffd0dbff9651
--- /dev/null
+++ b/pkgs/servers/web-apps/filesender/config_dir.patch
@@ -0,0 +1,56 @@
+diff --git a/classes/utils/Config.class.php b/classes/utils/Config.class.php
+index d11d9b19..70926b5f 100644
+--- a/classes/utils/Config.class.php
++++ b/classes/utils/Config.class.php
+@@ -116,7 +116,7 @@ class Config
+         }
+         
+         // Check if main config exists
+-        $main_config_file = FILESENDER_BASE.'/config/config.php';
++        $main_config_file = CONFIG_DIR.'/config.php';
+         if (!file_exists($main_config_file)) {
+             throw new ConfigFileMissingException($main_config_file);
+         }
+@@ -136,7 +136,7 @@ class Config
+ 
+ 
+         // load password file if it is there
+-        $pass_config_file = FILESENDER_BASE.'/config/config-passwords.php';
++        $pass_config_file = CONFIG_DIR.'/config-passwords.php';
+         if (file_exists($pass_config_file)) {
+             $config = array();
+             include_once($pass_config_file);
+@@ -153,7 +153,7 @@ class Config
+                 throw new ConfigBadParameterException('virtualhost');
+             }
+             
+-            $config_file = FILESENDER_BASE.'/config/'.$virtualhost.'/config.php';
++            $config_file = CONFIG_DIR.'/'.$virtualhost.'/config.php';
+             if (!file_exists($config_file)) {
+                 throw new ConfigFileMissingException($config_file);
+             } // Should exist even if empty
+diff --git a/includes/ConfigValidation.php b/includes/ConfigValidation.php
+index 5c1e7f61..59d5259d 100644
+--- a/includes/ConfigValidation.php
++++ b/includes/ConfigValidation.php
+@@ -33,7 +33,7 @@
+ // Require environment (fatal)
+ if(!defined('FILESENDER_BASE')) die('Missing environment');
+ 
+-if(!file_exists(FILESENDER_BASE.'/config/config.php'))
++if(!file_exists(CONFIG_DIR.'/config.php'))
+     die('Configuration file not found');
+ 
+ ConfigValidator::addCheck('site_url', 'string');
+diff --git a/includes/init.php b/includes/init.php
+index ba7fa82f..3e294890 100644
+--- a/includes/init.php
++++ b/includes/init.php
+@@ -35,6 +35,7 @@ if(PHP_INT_SIZE !== 8) {
+ }
+ 
+ define('FILESENDER_BASE', dirname( __DIR__ ));
++define('CONFIG_DIR', getenv('FILESENDER_CONFIG_DIR', true) ?: (FILESENDER_BASE.'/config'));
+ 
+ // Include classes autoloader
+ require_once(FILESENDER_BASE.'/classes/autoload.php');
diff --git a/pkgs/servers/web-apps/filesender/default.nix b/pkgs/servers/web-apps/filesender/default.nix
new file mode 100644
index 000000000000..4c97f5e72431
--- /dev/null
+++ b/pkgs/servers/web-apps/filesender/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "filesender";
+  version = "2.15";
+
+  src = fetchFromGitHub {
+    owner = "filesender";
+    repo = pname;
+    rev = "master-filesender-${version}";
+    sha256 = "0b53rv5i44cqc94im15ampigj9s5p0i3yzq7gqxkxfw6d5l688bp";
+  };
+
+  patches = [
+    # Filesender searches for the configuration in the same directory tree as
+    # the other source code. This patch makes it possible to define a different
+    # location for the configuration directory so the NixOS service can write
+    # the configuration without modifying the entire package.
+    ./config_dir.patch
+  ];
+
+  installPhase = ''
+    mkdir -p $out/
+    cp -R . $out/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Web application for sending large files to other users";
+    homepage = "https://filesender.org/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ jluttine ];
+  };
+}
