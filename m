From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/34] nixos/nextcloud: upgrade to php74
Date: Tue, 31 Mar 2020 20:32:04 +0000
Message-ID: <83896.patch.fc1034a1fab6@nixpkgs.nixlore.dev>
In-Reply-To: <83896@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896/commits/fc1034a1fab64bb386806901565e6dd2f2683f0f
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index d58a7d7c4514..c6c1cdadf027 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -6,12 +6,12 @@ let
   cfg = config.services.nextcloud;
   fpm = config.services.phpfpm.pools.nextcloud;
 
-  phpPackage = pkgs.php73.buildEnv {
+  phpPackage = pkgs.php74.buildEnv {
     exts = pp: with pp.exts; [
       bcmath calendar curl exif ftp filter gd gettext gmp intl json ldap
       mysqlnd opcache openssl pcntl pdo pdo_mysql pdo_odbc pdo_pgsql
       pdo_sqlite pgsql readline session soap sodium sqlite3 zip zlib mbstring
-      posix hash ctype dom simplexml xmlreader xmlwriter pp.apcu
+      posix ctype dom simplexml xmlreader xmlwriter pp.apcu
       pp.redis pp.memcached pp.imagick
     ];
     extraConfig = phpOptionsStr;
