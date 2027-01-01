From: "Liu-bits" <305512939+Liu-bits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libmysqlclient: 3.3.5 -> 3.4.12
Date: Fri, 01 Jan 2027 08:47:54 +0000
Message-ID: <610082.patch.506f99bff0ef@nixpkgs.nixlore.dev>
In-Reply-To: <610082@nixpkgs.nixlore.dev>
References: <610082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610082/commits/506f99bff0effedacfa9ef584bafba9b8f389a25
X-GitHub-Login: Liu-bits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101084754.0IIw_RX01wT1OY7IKecOshO5HUFryLgV8pn2ogpZItQ@z>

---
 pkgs/servers/sql/mariadb/connector-c/3_4.nix     |  9 +++++++++
 pkgs/servers/sql/mariadb/connector-c/default.nix | 13 +++++++++----
 pkgs/top-level/all-packages.nix                  |  6 ++++--
 3 files changed, 22 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/servers/sql/mariadb/connector-c/3_4.nix

diff --git a/pkgs/servers/sql/mariadb/connector-c/3_4.nix b/pkgs/servers/sql/mariadb/connector-c/3_4.nix
new file mode 100644
index 000000000000..d02fb8215c03
--- /dev/null
+++ b/pkgs/servers/sql/mariadb/connector-c/3_4.nix
@@ -0,0 +1,9 @@
+{ callPackage, ... }@args:
+
+callPackage ./. (
+  args
+  // {
+    version = "3.4.12";
+    hash = "sha256-TW7OQHUM41+iLj4bgiNxyYs0j8aJGoDa83lHL2aw7RI=";
+  }
+)
diff --git a/pkgs/servers/sql/mariadb/connector-c/default.nix b/pkgs/servers/sql/mariadb/connector-c/default.nix
index 03209eb20611..67e9b947890e 100644
--- a/pkgs/servers/sql/mariadb/connector-c/default.nix
+++ b/pkgs/servers/sql/mariadb/connector-c/default.nix
@@ -9,6 +9,7 @@
   zlib,
   zstd,
   libiconv,
+  nix-update-script,
   version,
   hash,
   ...
@@ -58,10 +59,10 @@ stdenv.mkDerivation {
 
   postPatch = ''
     substituteInPlace mariadb_config/mariadb_config.c.in \
-      --replace-fail '#define INCLUDE "-I%s/@INSTALL_INCLUDEDIR@ -I%s/@INSTALL_INCLUDEDIR@/mysql"' "#define INCLUDE \"-I$dev/include -I$dev/include/mysql\"" \
-      --replace-fail '#define LIBS    "-L%s/@INSTALL_LIBDIR@/ -lmariadb"' "#define LIBS    \"-L$out/lib/mariadb -lmariadb\"" \
+      --replace-fail '#define INCLUDE "-I%s/@INSTALL_INCLUDEDIR@ -I%s/@INSTALL_INCLUDEDIR@/mysql"' "#define INCLUDE \"-I$dev/include%.0s -I$dev/include/mysql%.0s\"" \
+      --replace-fail '#define LIBS    "-L%s/@INSTALL_LIBDIR@/ -lmariadb"' "#define LIBS    \"-L$out/lib/mariadb%.0s -lmariadb\"" \
       --replace-fail '#define PKG_LIBDIR "%s/@INSTALL_LIBDIR@"' "#define PKG_LIBDIR \"$out/lib/mariadb\"" \
-      --replace-fail '#define PLUGIN_DIR "%s/@INSTALL_PLUGINDIR@"' "#define PLUGIN_DIR \"$out/lib/mariadb/plugin\"" \
+      --replace-fail '#define PLUGIN_DIR "%s/@INSTALL_PLUGINDIR@"' "#define PLUGIN_DIR \"$out/lib/mariadb/plugin%.0s\"" \
       --replace-fail '#define PKG_PLUGINDIR "%s/@INSTALL_PLUGINDIR@"' "#define PKG_PLUGINDIR \"$out/lib/mariadb/plugin\""
   ''
   + lib.optionalString stdenv.hostPlatform.isStatic ''
@@ -107,11 +108,15 @@ stdenv.mkDerivation {
 
   __structuredAttrs = true;
 
+  passthru = lib.optionalAttrs (lib.versionAtLeast version "3.4") {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Client library that can be used to connect to MySQL or MariaDB";
     homepage = "https://github.com/mariadb-corporation/mariadb-connector-c";
     license = lib.licenses.lgpl21Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ liu-bits ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e3dacf041eec..5d33cee7b40d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6709,14 +6709,16 @@ with pkgs;
     libOnly = true;
   };
 
-  libmysqlclient = libmysqlclient_3_3;
+  libmysqlclient = libmysqlclient_3_4;
   libmysqlclient_3_1 = mariadb-connector-c_3_1;
   libmysqlclient_3_2 = mariadb-connector-c_3_2;
   libmysqlclient_3_3 = mariadb-connector-c_3_3;
-  mariadb-connector-c = mariadb-connector-c_3_3;
+  libmysqlclient_3_4 = mariadb-connector-c_3_4;
+  mariadb-connector-c = mariadb-connector-c_3_4;
   mariadb-connector-c_3_1 = callPackage ../servers/sql/mariadb/connector-c/3_1.nix { };
   mariadb-connector-c_3_2 = callPackage ../servers/sql/mariadb/connector-c/3_2.nix { };
   mariadb-connector-c_3_3 = callPackage ../servers/sql/mariadb/connector-c/3_3.nix { };
+  mariadb-connector-c_3_4 = callPackage ../servers/sql/mariadb/connector-c/3_4.nix { };
 
   inherit (import ../servers/sql/mariadb pkgs)
     mariadb_1011
