From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/26] php: Add json as default extension
Date: Tue, 17 Mar 2020 17:20:48 +0000
Message-ID: <82794.patch.bec071236a93@nixpkgs.nixlore.dev>
In-Reply-To: <82794@nixpkgs.nixlore.dev>
References: <82794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82794/commits/bec071236a9368b3855ec4f087f26b03b7471eca
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 49dbc1d8b676..b5b86dfa10e4 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -218,7 +218,7 @@ let
 
   defaultPhpExtensions = {
     exts = pp: with pp.exts; ([
-      bcmath calendar curl exif ftp gd gettext gmp intl ldap mysqli
+      bcmath calendar curl exif ftp gd gettext gmp intl json ldap mysqli
       mysqlnd opcache openssl pcntl pdo pdo_mysql pdo_odbc pdo_pgsql
       pgsql readline soap sodium sqlite3 zip zlib
     ] ++ lib.optionals (!stdenv.isDarwin) [ imap ]);
