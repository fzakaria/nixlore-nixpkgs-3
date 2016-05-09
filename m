From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] change group of local config to services and fix permissions so users can actually write there.
Date: Mon, 09 May 2016 09:37:24 +0000
Message-ID: <15317.patch.36256b29d5cd@nixpkgs.nixlore.dev>
In-Reply-To: <15317@nixpkgs.nixlore.dev>
References: <15317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15317/commits/36256b29d5cde928e71013a9c5bcd89ec17dbcb3
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/roles/mongodb.nix    | 2 +-
 nixos/modules/flyingcircus/roles/mysql.nix      | 2 +-
 nixos/modules/flyingcircus/roles/nginx.nix      | 2 +-
 nixos/modules/flyingcircus/roles/postgresql.nix | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/flyingcircus/roles/mongodb.nix b/nixos/modules/flyingcircus/roles/mongodb.nix
index 8bb39d5ce5a7..3fbfd3f9f1a9 100644
--- a/nixos/modules/flyingcircus/roles/mongodb.nix
+++ b/nixos/modules/flyingcircus/roles/mongodb.nix
@@ -46,7 +46,7 @@ in
     };
     system.activationScripts.flyingcircus_mongodb = ''
       install -d -o ${toString config.ids.uids.mongodb} /srv/mongodb
-      install -d -o ${toString config.ids.uids.mongodb} -g service /etc/local/mongodb
+      install -d -o ${toString config.ids.uids.mongodb} -g service -m 02775 /etc/local/mongodb
     '';
     security.sudo.extraConfig = ''
       # Service users may switch to the mongodb system user
diff --git a/nixos/modules/flyingcircus/roles/mysql.nix b/nixos/modules/flyingcircus/roles/mysql.nix
index bba34e5f171e..72124a43087e 100644
--- a/nixos/modules/flyingcircus/roles/mysql.nix
+++ b/nixos/modules/flyingcircus/roles/mysql.nix
@@ -139,7 +139,7 @@ in
             # * set password
             # * write password to /etc/mysql/mysql.passwd
             # * create initial /root/.my.cnf if none exists
-            install -d -o mysql -g service /etc/local/mysql/
+            install -d -o mysql -g service  -m 02775 /etc/local/mysql/
 
             umask 0066
             if [[ ! -f ${root_password_file} ]]; then
diff --git a/nixos/modules/flyingcircus/roles/nginx.nix b/nixos/modules/flyingcircus/roles/nginx.nix
index 547ee4519621..77925fb5f4de 100644
--- a/nixos/modules/flyingcircus/roles/nginx.nix
+++ b/nixos/modules/flyingcircus/roles/nginx.nix
@@ -128,7 +128,7 @@ in
 
     system.activationScripts.nginx = ''
       install -d -o ${toString config.ids.uids.nginx} /var/log/nginx
-      install -d -o ${toString config.ids.uids.nginx} /etc/local/nginx
+      install -d -o ${toString config.ids.uids.nginx} -g service -m 02775 /etc/local/nginx
     '';
 
     environment.etc = {
diff --git a/nixos/modules/flyingcircus/roles/postgresql.nix b/nixos/modules/flyingcircus/roles/postgresql.nix
index 00129a0c7869..473b63b80774 100644
--- a/nixos/modules/flyingcircus/roles/postgresql.nix
+++ b/nixos/modules/flyingcircus/roles/postgresql.nix
@@ -114,7 +114,7 @@ in
     };
     system.activationScripts.flyingcircus_postgresql = ''
       install -d -o ${toString config.ids.uids.postgres} /srv/postgresql
-      install -d -o ${toString config.ids.uids.postgres} -g service /etc/local/postgresql/${version}
+      install -d -o ${toString config.ids.uids.postgres} -g service  -m 02775 /etc/local/postgresql/${version}
     '';
     security.sudo.extraConfig = ''
       # Service users may switch to the postgres system user
