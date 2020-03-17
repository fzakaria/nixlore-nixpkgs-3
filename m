From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] phpPackages.exts.mysqlnd: Use a proper patch instead of sed
Date: Tue, 17 Mar 2020 17:20:53 +0000
Message-ID: <82794.patch.06aa5d0ef1a8@nixpkgs.nixlore.dev>
In-Reply-To: <82794@nixpkgs.nixlore.dev>
References: <82794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82794/commits/06aa5d0ef1a8fb69fb5997ad79aeaa5030c79e65
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, document why the patch is needed.
---
 pkgs/top-level/php-packages.nix | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 95a60a4f5281..05cf10f3d7fd 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -843,12 +843,25 @@ let
         doCheck = false; }
       { name = "mysqlnd";
         buildInputs = [ zlib openssl ];
-        postPhpize = ''
-          sed -i '/#include "php.h"/i\
-          #ifdef HAVE_CONFIG_H\
-          #include "config.h"\
-          #endif' php_mysqlnd.c
-        '' + lib.optionalString (lib.versionOlder php.version "7.4") ''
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
           substituteInPlace configure --replace '$OPENSSL_LIBDIR' '${openssl}/lib' \
                                       --replace '$OPENSSL_INCDIR' '${openssl.dev}/include'
         ''; }
