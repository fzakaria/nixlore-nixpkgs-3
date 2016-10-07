From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] mariadb: Don't install mysqlbug
Date: Fri, 07 Oct 2016 10:10:36 +0000
Message-ID: <19321.patch.397764035e4d@nixpkgs.nixlore.dev>
In-Reply-To: <19321@nixpkgs.nixlore.dev>
References: <19321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19321/commits/397764035e4dccc9a2d8eb39446880afa9ea5cbb
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes a dependency on gcc.

(cherry picked from commit 33da338bde291c664eb124ad8948a311c81ed221)
---
 pkgs/servers/sql/mariadb/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 795477c85605..ebaecd2bb875 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -14,7 +14,6 @@ mariadb = everything // {
   lib = client; # compat. with the old mariadb split
 };
 
-
 common = rec { # attributes common to both builds
   version = "10.1.17";
 
@@ -155,6 +154,9 @@ everything = stdenv.mkDerivation (common // {
   postInstall = common.postInstall + ''
     rm -r "$out"/{mysql-test,sql-bench,data} # Don't need testing data
     rm "$out"/share/man/man1/mysql-test-run.pl.1
+
+    # Don't install mysqlbug to prevent a dependency on gcc.
+    rm $out/bin/mysqlbug
   '';
 });
 
