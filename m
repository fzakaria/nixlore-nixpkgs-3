From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] mariadb.connector-c: Use multiple outputs to reduce closure size
Date: Tue, 29 Oct 2019 15:01:49 +0000
Message-ID: <72257.patch.ce2bb4de26ad@nixpkgs.nixlore.dev>
In-Reply-To: <72257@nixpkgs.nixlore.dev>
References: <72257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72257/commits/ce2bb4de26ad7020b6dee7793c31d19409ebe805
X-GitHub-Login: ezemtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/default.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index b0fdd333238b..e13dea773ad5 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -234,7 +234,12 @@ connector-c = stdenv.mkDerivation rec {
     name   = "mariadb-connector-c-${version}-src.tar.gz";
   };
 
-  # outputs = [ "dev" "out" ]; FIXME: cmake variables don't allow that < 3.0
+  postPatch = ''
+    substituteInPlace mariadb_config/mariadb_config.c.in \
+        --replace '-I@PREFIX_INSTALL_DIR@' "-I''${!outputDev}"
+  '';
+
+  outputs = [ "out" "dev" ];
   cmakeFlags = [
     "-DWITH_EXTERNAL_ZLIB=ON"
     "-DMYSQL_UNIX_ADDR=/run/mysqld/mysqld.sock"
@@ -251,10 +256,14 @@ connector-c = stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  postInstall = ''
+    moveToOutput bin/mariadb_config ''${!outputDev}
+  '';
+
   postFixup = ''
-    ln -sv mariadb_config $out/bin/mysql_config
-    ln -sv mariadb $out/lib/mysql
-    ln -sv mariadb $out/include/mysql
+    ln -sv mariadb_config ''${!outputDev}/bin/mysql_config
+    ln -sv mariadb ''${!outputLib}/lib/mysql
+    ln -sv mariadb ''${!outputDev}/include/mysql
   '';
 
   meta = with stdenv.lib; {
