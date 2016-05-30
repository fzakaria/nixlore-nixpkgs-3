From: "endian0A" <matthew.deren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Clean up
Date: Mon, 30 May 2016 22:12:38 +0000
Message-ID: <15844.patch.afaa59728d2a@nixpkgs.nixlore.dev>
In-Reply-To: <15844@nixpkgs.nixlore.dev>
References: <15844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15844/commits/afaa59728d2af7b36e68b4d600864031d8c0efdc
X-GitHub-Login: endian0A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/metasploit/configs/database.yml  | 21 ----------
 .../security/metasploit/configs/msf_config.sh | 38 -------------------
 .../security/metasploit/configs/msfpaths.txt  |  3 --
 3 files changed, 62 deletions(-)
 delete mode 100644 pkgs/tools/security/metasploit/configs/database.yml
 delete mode 100644 pkgs/tools/security/metasploit/configs/msf_config.sh
 delete mode 100644 pkgs/tools/security/metasploit/configs/msfpaths.txt

diff --git a/pkgs/tools/security/metasploit/configs/database.yml b/pkgs/tools/security/metasploit/configs/database.yml
deleted file mode 100644
index ebad42ecc238..000000000000
--- a/pkgs/tools/security/metasploit/configs/database.yml
+++ /dev/null
@@ -1,21 +0,0 @@
-cat <<EOF> $HOME/.msf4/database.yml
-# Development Database
-development: &pgsql
-  adapter: postgresql
-  database: msf_dev_db
-  username: msf
-  password: msf
-  host: localhost
-  port: 5432
-  pool: 5
-  timeout: 5
-
-# Production database -- same as dev
-production: &production
-  <<: *pgsql
-
-# Test database -- not the same, since it gets dropped all the time
-test:
-  <<: *pgsql
-  database: msf_test_db
-EOF
diff --git a/pkgs/tools/security/metasploit/configs/msf_config.sh b/pkgs/tools/security/metasploit/configs/msf_config.sh
deleted file mode 100644
index 6c9ba8d5449e..000000000000
--- a/pkgs/tools/security/metasploit/configs/msf_config.sh
+++ /dev/null
@@ -1,38 +0,0 @@
-cat <<EOF> $HOME/pg-utf8.sql
-update pg_database set datallowconn = TRUE where datname = 'template0';
-\c template0
-update pg_database set datistemplate = FALSE where datname = 'template1';
-drop database template1;
-create database template1 with template = template0 encoding = 'UTF8';
-update pg_database set datistemplate = TRUE where datname = 'template1';
-\c template1
-update pg_database set datallowconn = FALSE where datname = 'template0';
-\q
-EOF
-sudo -u postgres psql -f $HOME/pg-utf8.sql &&
-sudo -u postgres createuser msf -dRS &&
-sudo -u postgres psql -c \
-  "ALTER USER msf with ENCRYPTED PASSWORD 'msf';" &&
-sudo -u postgres createdb --owner msf msf_dev_db &&
-sudo -u postgres createdb --owner msf msf_test_db &&
-cat <<EOF> $HOME/.msf4/database.yml
-# Development Database
-development: &pgsql
-  adapter: postgresql
-  database: msf_dev_db
-  username: msf
-  password: msf
-  host: localhost
-  port: 5432
-  pool: 5
-  timeout: 5
-
-# Production database -- same as dev
-production: &production
-  <<: *pgsql
-
-# Test database -- not the same, since it gets dropped all the time
-test:
-  <<: *pgsql
-  database: msf_test_db
-EOF
diff --git a/pkgs/tools/security/metasploit/configs/msfpaths.txt b/pkgs/tools/security/metasploit/configs/msfpaths.txt
deleted file mode 100644
index 4dfb1e2abbe2..000000000000
--- a/pkgs/tools/security/metasploit/configs/msfpaths.txt
+++ /dev/null
@@ -1,3 +0,0 @@
-GEM_HOME=/home/matt/.gem/ruby/2.3.0/cache/
-GEM_PATH=/nix/store/7j49lcxbbcyn5lf2w9da8xm0kgn0b2ss-metasploit-framework-4.12.5/.gem/ruby/2.3.0
-
