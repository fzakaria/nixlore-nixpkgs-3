From: "Ekaterina Vaartis" <TyanNN@cocaine.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] [WIP] Bugzilla
Date: Tue, 13 Jun 2017 10:27:34 +0000
Message-ID: <26546.patch.26bf3e70698e@nixpkgs.nixlore.dev>
In-Reply-To: <26546@nixpkgs.nixlore.dev>
References: <26546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26546/commits/26bf3e70698e5ce81844b90a2b5719f37d0adf16
X-GitHub-Login: vaartis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-servers/apache-httpd/bugzilla.nix     | 170 ++++++++++++++++++
 pkgs/servers/bugzilla/default.nix             |  39 ++++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 211 insertions(+)
 create mode 100644 nixos/modules/services/web-servers/apache-httpd/bugzilla.nix
 create mode 100644 pkgs/servers/bugzilla/default.nix

diff --git a/nixos/modules/services/web-servers/apache-httpd/bugzilla.nix b/nixos/modules/services/web-servers/apache-httpd/bugzilla.nix
new file mode 100644
index 000000000000..a8e43a897d1c
--- /dev/null
+++ b/nixos/modules/services/web-servers/apache-httpd/bugzilla.nix
@@ -0,0 +1,170 @@
+{ config, pkgs, serverInfo, lib, ... }:
+
+with lib;
+
+let
+    httpd = serverInfo.serverConfig.package;
+
+    checksetupConfig = ''
+        \$answer{'ADMIN_LOGIN'} = '${config.adminLogin}';
+        \$answer{'ADMIN_EMAIL'} = '${config.adminEmail}';
+        \$answer{'ADMIN_PASSWORD'} = '${config.adminPass}';
+        \$answer{'ADMIN_REALNAME'} = '${config.adminRealname}';
+
+        \$answer{'SMTP_SERVER'} = '${config.smtpServer}';
+
+        \$answer{'NO_PAUSE'} = 1
+    '';
+
+    bugzillaRoot = pkgs.stdenv.mkDerivation rec {
+                    name = "bugzilla-5.1.1";
+
+                    src = pkgs.fetchurl {
+                        url = "https://ftp.mozilla.org/pub/webtools/${name}.tar.gz";
+                        sha256 = "2d18aec033e33222ef70f2ae6e17ffd59240bd4c322e2c29e88f8759eb9a343b";
+                    };
+
+                    propagatedBuildInputs = with pkgs.perlPackages; [ perl DateTime TimeDate Chart
+                                                       EmailMIME EmailSender GD GDGraph GDText SOAPLite
+                                                       NetLDAP TemplateToolkit MathRandomISAAC
+                                                       PatchReader TemplateGD DBI FileSlurp CGI PatchReader
+                                                       JSONXS AuthenRadius NetLDAP EncodeDetect FileCopyRecursive
+                                                       FileWhich HTMLScrubber EmailReply HTMLFormatTextWithLinks
+                                                       TextMarkdown CacheMemcachedFast MIMETools XMLTwig
+                                                       AuthenSASL NetSMTPSSL LWPProtocolHttps ApacheSizeLimit mod_perl2
+                                                       (if config.dbType == "Pg" then [ DBDPg pkgs.postgresql96 ] else null)
+                                                       FileMimeInfo
+                    ];
+
+                    # FIXME, how do you get settings from environment?
+                    configurePhase = ''
+                        perl checksetup.pl
+                        substituteInPlace localconfig\
+                            --replace "$db_driver = 'sqlite'" "$db_driver = '${config.dbType}'"\
+                            --replace "$db_host = 'localhost'" "$db_host = '${config.dbServer}'"\
+                            --replace "$db_name = 'bugs'" "$db_name = '${config.dbName}'"\
+                            --replace "$db_user = 'bugs'" "$db_user = '${config.dbUser}'"\
+                            --replace "$db_pass = \'\'" "$db_pass = '${config.dbPassword}';"\
+                            --replace "$db_port = 0" "$db_port = ${config.dbPort}"
+                        psql -U root -d postgres -c "
+                            DO \$\$
+                            BEGIN
+                                IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = '${config.dbUser}') THEN
+                                    CREATE USER ${config.dbUser} with PASSWORD '${config.dbPassword}';
+                                END IF;
+                                IF NOT EXISTS (SELECT 1 FROM pg_catalog.pg_database WHERE datname = '${config.dbName}') THEN
+                                    CREATE DATABASE OWNER ${config.dbUser} ${config.dbName};
+                                END IF;
+                            END \$\$"
+
+                        export PGPASSWORD="${config.dbPassword}"
+                        echo "${checksetupConfig}"  > checksetup_config.pl
+                        perl checksetup.pl checksetup_config.pl
+                    '';
+
+                    installPhase = ''
+                      find . -type d -name CVS -exec rm -rf {} \; || true
+                      find . -type f -name .cvsignore -exec rm -f {} \; || true
+                      rm -rf .bzr
+                      rm -rf .bzrrev
+                      rm -rf .bzrignore
+                      rm -rf .git
+                      rm -rf .gitignore
+
+                      cp -a ../${name} $out
+                      echo PassEnv PERL5LIB >> .htaccess
+                    '';
+    };
+in
+{
+
+    extraConfig = ''
+        PerlSwitches -w -T
+        PerlConfigRequire ${bugzillaRoot}/mod_perl.pl
+   '';
+    enablePerl = true;
+    documentRoot = bugzillaRoot;
+
+    options = {
+        enable = mkOption {
+            type = types.bool;
+            default = false;
+            description = "Enable bugzilla service";
+        };
+
+        # FIXME: use apache one
+        adminEmail = mkOption {
+            type = types.str;
+            default = "foo@bar.com";
+            description = "Admin email";
+        };
+
+        adminLogin = mkOption {
+            type = types.str;
+            default = "admin";
+            description = "Admin login";
+        };
+
+        smtpServer = mkOption {
+            type = types.str;
+            default = "localhost";
+            description = "SMTP server address";
+        };
+
+        adminPass = mkOption {
+            type = types.str;
+            default = "someLongPassword";
+            description = "Admin password";
+        };
+
+        adminRealname = mkOption {
+            type = types.str;
+            default = "";
+            description = "Admin real name";
+        };
+
+        dbType = mkOption {
+            type = types.enum [ "Pg" ];
+            default = "Pg";
+            example = "mysql";
+            description = "Database type";
+        };
+
+        dbServer = mkOption {
+            type = types.str;
+            default = "localhost"; # use a Unix domain socket
+            example = "10.0.2.2";
+            description = ''
+              The location of the database server.  Leave empty to use a
+              database server running on the same machine through a Unix
+              domain socket.
+            '';
+        };
+
+        dbName = mkOption {
+            type = types.string;
+            default = "bugs";
+            description = "Database name";
+        };
+
+        dbPort = mkOption {
+            type = types.str;
+            default = "0";
+            description = "Port for database, 0 means the default one";
+        };
+
+        dbUser = mkOption {
+            default = "bugs";
+            description = "The user name for accessing the database.";
+        };
+
+        dbPassword = mkOption {
+            default = "";
+            example = "foobar";
+            description = ''
+              The password of the database user.  Warning: this is stored in
+              cleartext in the Nix store!
+            '';
+        };
+    };
+}
diff --git a/pkgs/servers/bugzilla/default.nix b/pkgs/servers/bugzilla/default.nix
new file mode 100644
index 000000000000..1093ef9ebc41
--- /dev/null
+++ b/pkgs/servers/bugzilla/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, pkgs, fetchurl, perlPackages }:
+
+stdenv.mkDerivation rec {
+
+    name = "bugzilla-5.1.1";
+
+    src = fetchurl {
+        url = "https://ftp.mozilla.org/pub/webtools/${name}.tar.gz";
+        sha256 = "2d18aec033e33222ef70f2ae6e17ffd59240bd4c322e2c29e88f8759eb9a343b";
+    };
+
+    propagatedBuildInputs = with perlPackages; [ DateTime TimeDate Chart
+                                       EmailMIME EmailSender GD GDGraph GDText SOAPLite
+                                       NetLDAP TemplateToolkit MathRandomISAAC
+                                       PatchReader TemplateGD DBI FileSlurp CGI PatchReader
+                                       JSONXS AuthenRadius NetLDAP EncodeDetect FileCopyRecursive
+                                       FileWhich HTMLScrubber EmailReply HTMLFormatTextWithLinks
+                                       TextMarkdown CacheMemcachedFast MIMETools XMLTwig
+                                       DBDmysql DBDPg DBDSQLite AuthenSASL NetSMTPSSL
+                                       FileMimeInfo perl
+    ];
+
+    configurePhase = ''
+        perl checksetup.pl
+    '';
+
+    installPhase = ''
+      find . -type d -name CVS -exec rm -rf {} \; || true
+      find . -type f -name .cvsignore -exec rm -f {} \; || true
+      rm -rf .bzr
+      rm -rf .bzrrev
+      rm -rf .bzrignore
+      rm -rf .git
+      rm -rf .gitignore
+
+      install -d -m0755 $out/var/www/html/bugzilla
+      cp -a ../${name} $out/var/www/html/bugzilla
+    '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d929c23dd8cd..d687a7719e03 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10815,6 +10815,8 @@ with pkgs;
   atlassian-crowd = callPackage ../servers/atlassian/crowd.nix { };
   atlassian-jira = callPackage ../servers/atlassian/jira.nix { };
 
+  bugzilla = callPackage ../servers/bugzilla/default.nix { };
+
   cadvisor = callPackage ../servers/monitoring/cadvisor { };
 
   cassandra_2_1 = callPackage ../servers/nosql/cassandra/2.1.nix { };
