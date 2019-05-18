From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: change location configuration file to /etc/my.cnf
Date: Sat, 18 May 2019 08:42:47 +0000
Message-ID: <51314.c493660001@nixpkgs.nixlore.dev>
In-Reply-To: <51314@nixpkgs.nixlore.dev>
References: <51314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51314#issuecomment-493660001
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli need create new db without `log-bin=mysql-bin`
example
```
diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index 89291d4438f..a200cab4ba1 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -281,6 +281,13 @@ in

     environment.systemPackages = [mysql];

+    environment.etc."my-test.cnf".text =
+    ''
+      [mysqld]
+      port = 3306
+      datadir = /var/lib/mysql
+    '';
+
     environment.etc."my.cnf".text =
     ''
       [mysqld]
@@ -288,6 +295,8 @@ in
       datadir = ${cfg.dataDir}
       ${optionalString (cfg.bind != null) "bind-address = ${cfg.bind}" }
       ${optionalString (cfg.replication.role == "master" || cfg.replication.role == "slave") "log-bin=mysql-bin"}
+      ${optionalString (cfg.replication.role == "master" || cfg.replication.role == "slave") "log-bin-index=mysql-bin.index"}
+      ${optionalString (cfg.replication.role == "master" || cfg.replication.role == "slave") "relay-log=mysql-relay-bin"}
       ${optionalString (cfg.replication.role == "master" || cfg.replication.role == "slave") "server-id = ${toString cfg.replication.serverId}"}
       ${optionalString (cfg.ensureUsers != [])
       ''
@@ -318,7 +327,7 @@ in
             if ! test -e ${cfg.dataDir}/mysql; then
                 mkdir -m 0700 -p ${cfg.dataDir}
                 chown -R ${cfg.user} ${cfg.dataDir}
-                ${mysql}/bin/mysql_install_db --defaults-file=/etc/my.cnf ${installOptions}
+                ${mysql}/bin/mysql_install_db --defaults-file=/etc/my-test.cnf ${installOptions}
                 touch /tmp/mysql_init
             fi

```
I do not know how to fix it

And need to add replication 
--log-basename = master/slave1/slave2
--relay-log=mysqld-relay-bin
https://mariadb.com/kb/en/library/setting-up-replication/
