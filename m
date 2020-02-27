From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/mysql: fix service so it works with percona-server56
Date: Thu, 27 Feb 2020 00:11:50 +0000
Message-ID: <81151.patch.a3c431f8fb00@nixpkgs.nixlore.dev>
In-Reply-To: <81151@nixpkgs.nixlore.dev>
References: <81151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81151/commits/a3c431f8fb00cd8003749e0514284a1259257404
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mysql.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index f9e657f57742..d185d08a7d83 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -9,6 +9,7 @@ let
   mysql = cfg.package;
 
   isMariaDB = lib.getName mysql == lib.getName pkgs.mariadb;
+  isPercona56 = lib.getName mysql == lib.getName pkgs.percona-server56;
 
   mysqldOptions =
     "--user=${cfg.user} --datadir=${cfg.dataDir} --basedir=${mysql}";
@@ -358,7 +359,7 @@ in
           pkgs.nettools
         ];
 
-        preStart = if isMariaDB then ''
+        preStart = if (isMariaDB || isPercona56) then ''
           if ! test -e ${cfg.dataDir}/mysql; then
             ${mysql}/bin/mysql_install_db --defaults-file=/etc/my.cnf ${mysqldOptions}
             touch /tmp/mysql_init
