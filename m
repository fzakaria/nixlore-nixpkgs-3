From: "Igor Pashev" <pashev.igor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] PostgreSQL 9.4.x
Date: Tue, 23 Dec 2014 18:37:42 +0000
Message-ID: <5449.patch.eea3039e5428@nixpkgs.nixlore.dev>
In-Reply-To: <5449@nixpkgs.nixlore.dev>
References: <5449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5449/commits/eea3039e5428f209bcd6122dedb3edab45539dbd
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/9.4.x.nix         | 49 +++++++++++++++++++
 ...ostgresql-9.4-dont-check-private-key.patch | 22 +++++++++
 pkgs/top-level/all-packages.nix               |  3 +-
 3 files changed, 73 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/sql/postgresql/9.4.x.nix
 create mode 100644 pkgs/servers/sql/postgresql/postgresql-9.4-dont-check-private-key.patch

diff --git a/pkgs/servers/sql/postgresql/9.4.x.nix b/pkgs/servers/sql/postgresql/9.4.x.nix
new file mode 100644
index 000000000000..3893760bade8
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/9.4.x.nix
@@ -0,0 +1,49 @@
+{ stdenv, fetchurl, zlib, readline, libossp_uuid, openssl }:
+
+with stdenv.lib;
+
+let version = "9.4.0"; in
+
+stdenv.mkDerivation rec {
+  name = "postgresql-${version}";
+
+  src = fetchurl {
+    url = "mirror://postgresql/source/v${version}/${name}.tar.bz2";
+    sha256 = "7a35c3cb77532f7b15702e474d7ef02f0f419527ee80a4ca6036fffb551625a5";
+  };
+
+  buildInputs = [ zlib readline openssl ] ++ optionals (!stdenv.isDarwin) [ libossp_uuid ];
+
+  enableParallelBuilding = true;
+
+  makeFlags = [ "world" ];
+
+  configureFlags = [
+    "--with-openssl"
+    ]
+    ++ optionals (!stdenv.isDarwin) ["--with-ossp-uuid"]
+    ;
+
+  patches = [
+    ./disable-resolve_symlinks-94.patch
+    ./less-is-more.patch
+    ./postgresql-9.4-dont-check-private-key.patch
+    ];
+
+  installTargets = [ "install-world" ];
+
+  LC_ALL = "C";
+
+  passthru = {
+    inherit readline;
+    psqlSchema = "9.4";
+  };
+
+  meta = {
+    homepage = http://www.postgresql.org/ ;
+    description = "A powerful, open source object-relational database system";
+    license = stdenv.lib.licenses.postgresql;
+    maintainers = with stdenv.lib.maintainers; [ aristid ocharles ];
+    hydraPlatforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/postgresql-9.4-dont-check-private-key.patch b/pkgs/servers/sql/postgresql/postgresql-9.4-dont-check-private-key.patch
new file mode 100644
index 000000000000..330ea9f23db4
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/postgresql-9.4-dont-check-private-key.patch
@@ -0,0 +1,22 @@
+Description: Do not check private key access mode.
+ This allows having a key in nix store
+Index: postgresql-9.4-9.4~rc1/src/backend/libpq/be-secure.c
+===================================================================
+--- postgresql-9.4-9.4~rc1.orig/src/backend/libpq/be-secure.c
++++ postgresql-9.4-9.4~rc1/src/backend/libpq/be-secure.c
+@@ -865,6 +865,7 @@ initialize_SSL(void)
+ 		 * of a reasonable check to apply on Windows.  (See also the data
+ 		 * directory permission check in postmaster.c)
+ 		 */
++#if 0
+ #if !defined(WIN32) && !defined(__CYGWIN__)
+ 		if (!S_ISREG(buf.st_mode) || (buf.st_mode & (S_IWGRP | S_IRWXO)) ||
+ 			((buf.st_uid != geteuid()) && buf.st_uid != 0))
+@@ -876,6 +877,7 @@ initialize_SSL(void)
+ database user or root, must have no write permission for \"group\", and must \
+ have no permissions for \"other\".")));
+ #endif
++#endif
+ 
+ 		if (SSL_CTX_use_PrivateKey_file(SSL_context,
+ 										ssl_key_file,
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0fb2f6d159ec..16312aa42f2c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7801,7 +7801,8 @@ let
 
   postgresql94beta2 = callPackage ../servers/sql/postgresql/9.4beta2.nix { };
   postgresql94beta3 = callPackage ../servers/sql/postgresql/9.4beta3.nix { };
-  postgresql94 = postgresql94beta3;
+
+  postgresql94 = callPackage ../servers/sql/postgresql/9.4.x.nix { };
 
   postgresql_jdbc = callPackage ../servers/sql/postgresql/jdbc { };
 
