From: "Nicolai Kamphenkel" <nicolai@kamphenkel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update mysql.nix
Date: Tue, 23 Oct 2018 19:50:01 +0000
Message-ID: <48913.patch.c7ae959a3d49@nixpkgs.nixlore.dev>
In-Reply-To: <48913@nixpkgs.nixlore.dev>
References: <48913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48913/commits/c7ae959a3d49e95b5a944c624899488dcd2126b7
X-GitHub-Login: TheZyppi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ensure Databases and User does not work if the root password has changed
---
 nixos/modules/services/databases/mysql.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index 0dde9ee6e2e5..f83cf1f10a5f 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -353,7 +353,7 @@ in
               ${concatMapStrings (database: ''
                 echo "CREATE DATABASE IF NOT EXISTS ${database};"
               '') cfg.ensureDatabases}
-              ) | ${mysql}/bin/mysql -u root -N
+              ) | ${mysql}/bin/mysql -u root -p${cfg.rootPassword} -N
             ''}
 
             ${concatMapStrings (user:
@@ -362,7 +362,7 @@ in
                   ${concatStringsSep "\n" (mapAttrsToList (database: permission: ''
                   echo "GRANT ${permission} ON ${database} TO '${user.name}'@'localhost';"
                   '') user.ensurePermissions)}
-                ) | ${mysql}/bin/mysql -u root -N
+                ) | ${mysql}/bin/mysql -u root -p${cfg.rootPassword} -N
               '') cfg.ensureUsers}
 
           ''; # */
