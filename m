From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/26] phpPackages.exts.mysqlnd: Fix building with PHP <7.4
Date: Tue, 17 Mar 2020 17:20:49 +0000
Message-ID: <82794.patch.a4d78273d08b@nixpkgs.nixlore.dev>
In-Reply-To: <82794@nixpkgs.nixlore.dev>
References: <82794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82794/commits/a4d78273d08b44f2e8055c55b7b108ef631a43db
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index a6287770b3b2..bf83059747b8 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -842,14 +842,15 @@ let
         configureFlags = [ "--with-mysqli=mysqlnd" "--with-mysql-sock=/run/mysqld/mysqld.sock" ];
         doCheck = false; }
       { name = "mysqlnd";
-        buildInputs = [ zlib openssl ]
-          ++ lib.optional (lib.versionOlder php.version "7.4") [ openssl.dev ];
-        internalDeps = [ "openssl" ];
+        buildInputs = [ zlib openssl ];
         postPhpize = ''
           sed -i '/#include "php.h"/i\
           #ifdef HAVE_CONFIG_H\
           #include "config.h"\
           #endif' php_mysqlnd.c
+        '' + lib.optionalString (lib.versionOlder php.version "7.4") ''
+          substituteInPlace configure --replace '$OPENSSL_LIBDIR' '${openssl}/lib' \
+                                      --replace '$OPENSSL_INCDIR' '${openssl.dev}/include'
         ''; }
       # oci8 (7.4, 7.3, 7.2)
       # odbc (7.4, 7.3, 7.2)
