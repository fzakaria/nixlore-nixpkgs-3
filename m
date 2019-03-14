From: "Robin Stumm" <serverkorken@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] nixos/mysql: fix option `ensureDatabases`
Date: Thu, 14 Mar 2019 21:24:29 +0000
Message-ID: <57667.patch.6792ad7f1eb9@nixpkgs.nixlore.dev>
In-Reply-To: <57667@nixpkgs.nixlore.dev>
References: <57667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57667/commits/6792ad7f1eb97f17ff94d7a2783867b73859e8e5
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The database name needs to be quoted
in case it contains special characters
so the MySQL service does not fail to start.

(cherry picked from commit 429c0bf60cc6aba6e80b4528215a9494bdfaf2c3)
---
 nixos/modules/services/databases/mysql.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index 612849bc2c54..51d3875740eb 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -361,7 +361,7 @@ in
             ${optionalString (cfg.ensureDatabases != []) ''
               (
               ${concatMapStrings (database: ''
-                echo "CREATE DATABASE IF NOT EXISTS ${database};"
+                echo "CREATE DATABASE IF NOT EXISTS \`${database}\`;"
               '') cfg.ensureDatabases}
               ) | ${mysql}/bin/mysql -u root -N
             ''}
