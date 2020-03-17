From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/26] php: Add opcache to default extensions
Date: Tue, 17 Mar 2020 17:20:41 +0000
Message-ID: <82794.patch.a4cf0b50c705@nixpkgs.nixlore.dev>
In-Reply-To: <82794@nixpkgs.nixlore.dev>
References: <82794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82794/commits/a4cf0b50c70535a5f247062cd5189ec95b4ae789
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opcache significantly increases PHP's performance and is by default
enabled on Debian based distributions. Not having it enabled by
default results in a puzzling performance loss for anyone attempting
to migrate from Debian/Ubuntu to NixOS who is unaware of
this. Therefore, enable it by default.
---
 pkgs/development/interpreters/php/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 854c53cc1a23..51aecd9e4d50 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -219,7 +219,7 @@ let
   defaultPhpExtensions = {
     exts = pp: with pp.exts; ([
       bcmath calendar curl exif ftp gd gettext gmp intl ldap mysqli
-      mysqlnd openssl pcntl pdo pdo_mysql pdo_odbc pdo_pgsql
+      mysqlnd opcache openssl pcntl pdo pdo_mysql pdo_odbc pdo_pgsql
       pgsql readline soap sodium sqlite3 zip zlib
     ] ++ lib.optionals (!stdenv.isDarwin) [ imap ]);
   };
