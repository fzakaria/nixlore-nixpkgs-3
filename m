From: "Igor Pashev" <pashev.igor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] PostgreSQL: enabled OpenSSL support
Date: Tue, 09 Dec 2014 11:25:33 +0000
Message-ID: <5271.patch.b966300a8956@nixpkgs.nixlore.dev>
In-Reply-To: <5271@nixpkgs.nixlore.dev>
References: <5271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5271/commits/b966300a89563b37fe4647240afadca1dbfe4da9
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/9.2.x.nix         | 18 +++++--
 pkgs/servers/sql/postgresql/9.3.x.nix         | 21 +++++---
 pkgs/servers/sql/postgresql/9.4rc1.nix        | 49 +++++++++++++++++++
 ...ostgresql-9.4-dont-check-private-key.patch | 22 +++++++++
 pkgs/top-level/all-packages.nix               |  3 +-
 5 files changed, 101 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/servers/sql/postgresql/9.4rc1.nix
 create mode 100644 pkgs/servers/sql/postgresql/postgresql-9.4-dont-check-private-key.patch

diff --git a/pkgs/servers/sql/postgresql/9.2.x.nix b/pkgs/servers/sql/postgresql/9.2.x.nix
index fdfb5a17b54f..65dfd21feba4 100644
--- a/pkgs/servers/sql/postgresql/9.2.x.nix
+++ b/pkgs/servers/sql/postgresql/9.2.x.nix
@@ -1,4 +1,6 @@
-{ stdenv, fetchurl, zlib, readline }:
+{ stdenv, fetchurl, zlib, readline, libossp_uuid, openssl }:
+
+with stdenv.lib;
 
 let version = "9.2.9"; in
 
@@ -10,13 +12,23 @@ stdenv.mkDerivation rec {
     sha256 = "94ec6d330f125b6fc725741293073b07d7d20cc3e7b8ed127bc3d14ad2370197";
   };
 
-  buildInputs = [ zlib readline ];
+  buildInputs = [ zlib readline openssl ] ++ optionals (!stdenv.isDarwin) [ libossp_uuid ];
 
   enableParallelBuilding = true;
 
   makeFlags = [ "world" ];
 
-  patches = [ ./disable-resolve_symlinks.patch ./less-is-more.patch ];
+  configureFlags = [
+    "--with-openssl"
+    ]
+    ++ optionals (!stdenv.isDarwin) ["--with-ossp-uuid"]
+    ;
+
+  patches = [
+    ./disable-resolve_symlinks.patch
+    ./less-is-more.patch
+    ./postgresql-9.4-dont-check-private-key.patch
+    ];
 
   installTargets = [ "install-world" ];
 
diff --git a/pkgs/servers/sql/postgresql/9.3.x.nix b/pkgs/servers/sql/postgresql/9.3.x.nix
index 40f07d8ffe15..b83fff5f33ec 100644
--- a/pkgs/servers/sql/postgresql/9.3.x.nix
+++ b/pkgs/servers/sql/postgresql/9.3.x.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, zlib, readline, libossp_uuid }:
+{ stdenv, fetchurl, zlib, readline, libossp_uuid, openssl }:
 
 with stdenv.lib;
 
@@ -12,18 +12,23 @@ stdenv.mkDerivation rec {
     sha256 = "14176ffb1f90a189e7626214365be08ea2bfc26f26994bafb4235be314b9b4b0";
   };
 
-  buildInputs = [ zlib readline ] ++ optionals (!stdenv.isDarwin) [ libossp_uuid ];
+  buildInputs = [ zlib readline openssl ] ++ optionals (!stdenv.isDarwin) [ libossp_uuid ];
 
   enableParallelBuilding = true;
 
   makeFlags = [ "world" ];
 
-  configureFlags = optional (!stdenv.isDarwin)
-    ''
-      --with-ossp-uuid
-    '';
-
-  patches = [ ./disable-resolve_symlinks.patch ./less-is-more.patch ];
+  configureFlags = [
+    "--with-openssl"
+    ]
+    ++ optionals (!stdenv.isDarwin) ["--with-ossp-uuid"]
+    ;
+
+  patches = [
+    ./disable-resolve_symlinks.patch
+    ./less-is-more.patch
+    ./postgresql-9.4-dont-check-private-key.patch
+    ];
 
   installTargets = [ "install-world" ];
 
diff --git a/pkgs/servers/sql/postgresql/9.4rc1.nix b/pkgs/servers/sql/postgresql/9.4rc1.nix
new file mode 100644
index 000000000000..a06e5e7015a6
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/9.4rc1.nix
@@ -0,0 +1,49 @@
+{ stdenv, fetchurl, zlib, readline, libossp_uuid, openssl }:
+
+with stdenv.lib;
+
+let version = "9.4rc1"; in
+
+stdenv.mkDerivation rec {
+  name = "postgresql-${version}";
+
+  src = fetchurl {
+    url = "mirror://postgresql/source/v${version}/${name}.tar.bz2";
+    sha256 = "6ce91d78fd6c306536f5734dbaca10889814b9d0fe0b38a41b3e635d95241c7c";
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
index 68712a254ed4..7535978a061e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7761,7 +7761,8 @@ let
 
   postgresql94beta2 = callPackage ../servers/sql/postgresql/9.4beta2.nix { };
   postgresql94beta3 = callPackage ../servers/sql/postgresql/9.4beta3.nix { };
-  postgresql94 = postgresql94beta3;
+  postgresql94rc1   = callPackage ../servers/sql/postgresql/9.4rc1.nix { };
+  postgresql94      = postgresql94rc1;
 
   postgresql_jdbc = callPackage ../servers/sql/postgresql/jdbc { };
 
