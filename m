From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] phpPackages.exts.mysqlnd: Fix building with PHP <7.4
Date: Fri, 27 Mar 2020 17:36:08 +0000
Message-ID: <83514.patch.8ac0a410f3f7@nixpkgs.nixlore.dev>
In-Reply-To: <83514@nixpkgs.nixlore.dev>
References: <83514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83514/commits/8ac0a410f3f709afcd398d75565ce9b421080942
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 30 ++++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 5860866fb8f4..fc0ffa790d2f 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -843,14 +843,28 @@ let
         configureFlags = [ "--with-mysqli=mysqlnd" "--with-mysql-sock=/run/mysqld/mysqld.sock" ];
         doCheck = false; }
       { name = "mysqlnd";
-        buildInputs = [ zlib openssl ]
-          ++ lib.optional (lib.versionOlder php.version "7.4") [ openssl.dev ];
-        internalDeps = [ "openssl" ];
-        postPhpize = ''
-          sed -i '/#include "php.h"/i\
-          #ifdef HAVE_CONFIG_H\
-          #include "config.h"\
-          #endif' php_mysqlnd.c
+        buildInputs = [ zlib openssl ];
+        # The configure script builds a config.h which is never
+        # included. Let's include it in the main file, php_mysqlnd.c.
+        patches = [
+          (pkgs.writeText "mysqlnd_config.patch" ''
+            --- a/php_mysqlnd.c
+            +++ b/php_mysqlnd.c
+            @@ -17,6 +17,9 @@
+               +----------------------------------------------------------------------+
+             */
+
+            +#ifdef HAVE_CONFIG_H
+            +#include "config.h"
+            +#endif
+             #include "php.h"
+             #include "mysqlnd.h"
+             #include "mysqlnd_priv.h"
+          '')
+        ];
+        postPhpize = lib.optionalString (lib.versionOlder php.version "7.4") ''
+          substituteInPlace configure --replace '$OPENSSL_LIBDIR' '${openssl}/lib' \
+                                      --replace '$OPENSSL_INCDIR' '${openssl.dev}/include'
         ''; }
       # oci8 (7.4, 7.3, 7.2)
       # odbc (7.4, 7.3, 7.2)
