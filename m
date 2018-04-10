From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/61] postgresqlPackages: make PGXS install phase Nix-compatible
Date: Tue, 10 Apr 2018 18:24:08 +0000
Message-ID: <38698.patch.49dbf9f28ec3@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/49dbf9f28ec32af8cbe0413f5c612b3bc4538372
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By fixing the (non-overrideable) PGXS installation directory variables
in the Postgres expression, any further extensions can be installed
using traditional pg_config-based PGXS Makefile build systems. This that
overriding 'installPhase' is no longer necessary; an ordinary PREFIX=...
will work, just like most Makefile build systems.

Aside from being cleaner, less-error prone, and easier to write, this is
also another piece necessary for useable JIT support.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/servers/sql/postgresql/default.nix       |  5 ++++
 .../servers/sql/postgresql/ext/cstore_fdw.nix |  8 +----
 pkgs/servers/sql/postgresql/ext/pg_cron.nix   |  8 +----
 pkgs/servers/sql/postgresql/ext/pg_hll.nix    |  8 +----
 pkgs/servers/sql/postgresql/ext/pg_jobmon.nix |  8 +----
 .../servers/sql/postgresql/ext/pg_journal.nix |  5 +---
 .../servers/sql/postgresql/ext/pg_partman.nix |  9 +-----
 pkgs/servers/sql/postgresql/ext/pg_repack.nix |  6 +---
 .../sql/postgresql/ext/pg_similarity.nix      | 12 ++++----
 pkgs/servers/sql/postgresql/ext/pg_topn.nix   |  8 +----
 pkgs/servers/sql/postgresql/ext/pgjwt.nix     |  7 ++---
 pkgs/servers/sql/postgresql/ext/pgroonga.nix  |  7 +----
 pkgs/servers/sql/postgresql/ext/pgtap.nix     |  4 +--
 pkgs/servers/sql/postgresql/ext/plv8.nix      | 10 +++----
 .../sql/postgresql/ext/tsearch_extras.nix     |  6 +---
 .../sql/postgresql/patches/pgxs-nix.patch     | 29 +++++++++++++++++++
 16 files changed, 56 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/servers/sql/postgresql/patches/pgxs-nix.patch

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 2e08d5fa3f18..3b7a5774541f 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -93,6 +93,11 @@ let
           done
         fi
 
+        # Fix the PGXS installation paths, since they can't write into the Nix store
+	patch -d "$out/lib/pgxs/src" < ${./patches/pgxs-nix.patch}
+	substituteInPlace "$out/lib/pgxs/src/Makefile.global" \
+	  --subst-var-by NIX_POSTGRES_INCLUDE "$out/include"
+
         # Prevent a retained dependency on gcc-wrapper.
         substituteInPlace "$out/lib/pgxs/src/Makefile.global" --replace ${stdenv.cc}/bin/ld ld
       '' + lib.optionalString jitEnabled ''
diff --git a/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix b/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix
index 28243960848f..d6b0b3da7430 100644
--- a/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix
+++ b/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix
@@ -14,13 +14,7 @@ stdenv.mkDerivation rec {
     sha256 = "1cpkpbv4c82l961anzwp74r1jc8f0n5z5cvwy4lyrqg5jr501nd4";
   };
 
-  installPhase = ''
-    mkdir -p $out/{lib,share/extension}
-
-    cp *.so      $out/lib
-    cp *.sql     $out/share/extension
-    cp *.control $out/share/extension
-  '';
+  makeFlags = [ "PREFIX=$(out)" ];
 
   passthru = {
     versionCheck = postgresql.compareVersion "11" < 0;
diff --git a/pkgs/servers/sql/postgresql/ext/pg_cron.nix b/pkgs/servers/sql/postgresql/ext/pg_cron.nix
index 25118f7c758a..ce5e63608411 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_cron.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_cron.nix
@@ -13,13 +13,7 @@ stdenv.mkDerivation rec {
     sha256 = "0n74dx1wkg9qxvjhnx03028465ap3p97v2kzqww833dws1wqk5m1";
   };
 
-  installPhase = ''
-    mkdir -p $out/{lib,share/extension}
-
-    cp *.so      $out/lib
-    cp *.sql     $out/share/extension
-    cp *.control $out/share/extension
-  '';
+  makeFlags = [ "PREFIX=$(out)" ];
 
   passthru = {
     versionCheck = postgresql.compareVersion "9.5" >= 0;
diff --git a/pkgs/servers/sql/postgresql/ext/pg_hll.nix b/pkgs/servers/sql/postgresql/ext/pg_hll.nix
index 5f9cea00f972..7e9816d6136b 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_hll.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_hll.nix
@@ -13,13 +13,7 @@ stdenv.mkDerivation rec {
     sha256 = "044x9v9kjhxb0idqb9f5i7c3yygxxsqliswl4kspqy9f9qcblckl";
   };
 
-  installPhase = ''
-    mkdir -p $out/{lib,share/extension}
-
-    cp *.so      $out/lib
-    cp *.sql     $out/share/extension
-    cp *.control $out/share/extension
-  '';
+  makeFlags = [ "PREFIX=$(out)" ];
 
   passthru = {
     versionCheck = postgresql.compareVersion "11" < 0;
diff --git a/pkgs/servers/sql/postgresql/ext/pg_jobmon.nix b/pkgs/servers/sql/postgresql/ext/pg_jobmon.nix
index 9f60cf3ff5b3..b92618a2efa9 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_jobmon.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_jobmon.nix
@@ -13,13 +13,7 @@ stdenv.mkDerivation rec {
     sha256 = "09izh6j1rpkllmy2kjhd9pwzld6lryp7825129k5jbbvnavxv6g8";
   };
 
-  installPhase = ''
-    mkdir -p $out/share/extension
-
-    cp -v updates/*.sql $out/share/extension
-    cp -v sql/*.sql     $out/share/extension
-    cp -v *.control     $out/share/extension
-  '';
+  makeFlags = [ "PREFIX=$(out)" ];
 
   meta = with stdenv.lib; {
     description = "Log and monitor PostgreSQL jobs";
diff --git a/pkgs/servers/sql/postgresql/ext/pg_journal.nix b/pkgs/servers/sql/postgresql/ext/pg_journal.nix
index 3a5637e468d7..956fcd3617f9 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_journal.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_journal.nix
@@ -27,10 +27,7 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  installPhase = ''
-    mkdir -p $out/lib
-    cp pg_journal.so $out/lib
-  '';
+  makeFlags = [ "PREFIX=$(out)" ];
 
   meta = with stdenv.lib; {
     description = "Log PostgreSQL messages to systemd journal";
diff --git a/pkgs/servers/sql/postgresql/ext/pg_partman.nix b/pkgs/servers/sql/postgresql/ext/pg_partman.nix
index 29734c3da696..abf7d76824e8 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_partman.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_partman.nix
@@ -13,14 +13,7 @@ stdenv.mkDerivation rec {
     sha256 = "069m2y20pkpk7lw7d2spaa1zpkb47dmm76rxi1d4qvq3vgfd739m";
   };
 
-  installPhase = ''
-    mkdir -p $out/{lib,share/extension}
-
-    cp -v src/*.so      $out/lib
-    cp -v updates/*.sql $out/share/extension
-    cp -v sql/*.sql     $out/share/extension
-    cp -v *.control     $out/share/extension
-  '';
+  makeFlags = [ "PREFIX=$(out)" ];
 
   passthru = {
     versionCheck = postgresql.compareVersion "9.4" >= 0 && postgresql.compareVersion "11" < 0;
diff --git a/pkgs/servers/sql/postgresql/ext/pg_repack.nix b/pkgs/servers/sql/postgresql/ext/pg_repack.nix
index 47ac3b2ac424..d74716ae5013 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_repack.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_repack.nix
@@ -13,11 +13,7 @@ stdenv.mkDerivation rec {
     sha256 = "1mmd22nfaxjwnbl3i95f3ivmjvfqwdflgaczlg3129dbpwg265xr";
   };
 
-  installPhase = ''
-    install -D bin/pg_repack -t $out/bin/
-    install -D lib/pg_repack.so -t $out/lib/
-    install -D lib/{pg_repack--${version}.sql,pg_repack.control} -t $out/share/extension
-  '';
+  makeFlags = [ "PREFIX=$(out)" ];
 
   passthru = {
     versionCheck = postgresql.compareVersion "11" < 0;
diff --git a/pkgs/servers/sql/postgresql/ext/pg_similarity.nix b/pkgs/servers/sql/postgresql/ext/pg_similarity.nix
index aa204eec5a6d..806a8ab81cdd 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_similarity.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_similarity.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, gcc, postgresql }:
+{ stdenv, lib, fetchFromGitHub, postgresql }:
 
 stdenv.mkDerivation {
 
@@ -10,12 +10,10 @@ stdenv.mkDerivation {
     sha256 = "1z4v4r2yccdr8kz3935fnk1bc5vj0qj0apscldyap4wxlyi89xim";
   };
 
-  buildInputs = [ postgresql gcc ];
-  buildPhase = "USE_PGXS=1 make";
-  installPhase = ''
-    install -D pg_similarity.so -t $out/lib/
-    install -D ./{pg_similarity--unpackaged--1.0.sql,pg_similarity--1.0.sql,pg_similarity.control} -t $out/share/extension
-  '';
+  buildInputs = [ postgresql ];
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  USE_PGXS=1; # needed for 'make' to work
 
   meta = {
     description = ''
diff --git a/pkgs/servers/sql/postgresql/ext/pg_topn.nix b/pkgs/servers/sql/postgresql/ext/pg_topn.nix
index 00b712975a31..1f89f65b3efd 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_topn.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_topn.nix
@@ -14,13 +14,7 @@ stdenv.mkDerivation rec {
     sha256 = "00hc3hgnqv9xaalizbcvprb7s55sydj2qgk3rhgrdlwg2g025h62";
   };
 
-  installPhase = ''
-    mkdir -p $out/{lib,share/extension}
-
-    cp *.so      $out/lib
-    cp *.sql     $out/share/extension
-    cp *.control $out/share/extension
-  '';
+  makeFlags = [ "PREFIX=$(out)" ];
 
   passthru = {
     versionCheck = postgresql.compareVersion "9.4" >= 0;
diff --git a/pkgs/servers/sql/postgresql/ext/pgjwt.nix b/pkgs/servers/sql/postgresql/ext/pgjwt.nix
index 3185e2265744..503a09b0cd58 100644
--- a/pkgs/servers/sql/postgresql/ext/pgjwt.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgjwt.nix
@@ -11,11 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "1riz0xvwb6y02j0fljbr9hcbqb2jqs4njlivmavy9ysbcrrv1vrf";
   };
 
-  buildPhase = ":";
-  installPhase = ''
-    mkdir -p $out/share/extension
-    cp pg*sql *.control $out/share/extension
-  '';
+  buildInputs = [ postgresql ];
+  makeFlags = [ "PREFIX=$(out)" ];
 
   meta = with stdenv.lib; {
     description = "PostgreSQL implementation of JSON Web Tokens";
diff --git a/pkgs/servers/sql/postgresql/ext/pgroonga.nix b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
index 21f3b03c83b8..1b48e33aada7 100644
--- a/pkgs/servers/sql/postgresql/ext/pgroonga.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
@@ -12,12 +12,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ postgresql msgpack groonga ];
 
-  makeFlags = [ "HAVE_MSGPACK=1" ];
-
-  installPhase = ''
-    install -D pgroonga.so -t $out/lib/
-    install -D ./{pgroonga-*.sql,pgroonga.control} -t $out/share/extension
-  '';
+  makeFlags = [ "HAVE_MSGPACK=1" "PREFIX=$(out)" ];
 
   passthru = {
     versionCheck = postgresql.compareVersion "11" < 0;
diff --git a/pkgs/servers/sql/postgresql/ext/pgtap.nix b/pkgs/servers/sql/postgresql/ext/pgtap.nix
index c6eb4013c5ce..fa493448b8c9 100644
--- a/pkgs/servers/sql/postgresql/ext/pgtap.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgtap.nix
@@ -13,9 +13,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ postgresql perl perlPackages.TAPParserSourceHandlerpgTAP which ];
 
-  installPhase = ''
-    install -D {sql/pgtap--${version}.sql,pgtap.control} -t $out/share/extension
-  '';
+  makeFlags = [ "PREFIX=$(out)" ];
 
   meta = with stdenv.lib; {
     description = "pgTAP is a unit testing framework for PostgreSQL";
diff --git a/pkgs/servers/sql/postgresql/ext/plv8.nix b/pkgs/servers/sql/postgresql/ext/plv8.nix
index e37ada352a50..c090ebcc8777 100644
--- a/pkgs/servers/sql/postgresql/ext/plv8.nix
+++ b/pkgs/servers/sql/postgresql/ext/plv8.nix
@@ -14,13 +14,11 @@ stdenv.mkDerivation rec {
     sha256 = "1sfpxz0zcbinn6822j12lkwgrw9kfacrs83ic968rm489rl9w241";
   };
 
-  preConfigure = ''
-    substituteInPlace Makefile --replace '-lv8_libplatform' '-lv8_libplatform -lv8_libbase'
-  '';
+  makeFlags = [ "PREFIX=$(out)" ];
 
-  installPhase = ''
-    install -D plv8.so                                         -t $out/lib
-    install -D {plls,plcoffee,plv8}{--${version}.sql,.control} -t $out/share/extension
+  preConfigure = ''
+    substituteInPlace Makefile \
+      --replace '-lv8_libplatform' '-lv8_libplatform -lv8_libbase'
   '';
 
   passthru = {
diff --git a/pkgs/servers/sql/postgresql/ext/tsearch_extras.nix b/pkgs/servers/sql/postgresql/ext/tsearch_extras.nix
index 8b9e9322b479..42814e87f606 100644
--- a/pkgs/servers/sql/postgresql/ext/tsearch_extras.nix
+++ b/pkgs/servers/sql/postgresql/ext/tsearch_extras.nix
@@ -13,11 +13,7 @@ stdenv.mkDerivation rec {
 
   nativenativeBuildInputs = [ pkgconfig ];
   buildInputs = [ postgresql ];
-
-  installPhase = ''
-    install -D tsearch_extras.so -t $out/lib/
-    install -D ./{tsearch_extras--1.0.sql,tsearch_extras.control} -t $out/share/extension
-  '';
+  makeFlags = [ "PREFIX=$(out)" ];
 
   meta = with stdenv.lib; {
     description = "Provides a few PostgreSQL functions for a lower-level data full text search";
diff --git a/pkgs/servers/sql/postgresql/patches/pgxs-nix.patch b/pkgs/servers/sql/postgresql/patches/pgxs-nix.patch
new file mode 100644
index 000000000000..478dc0a4686f
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/patches/pgxs-nix.patch
@@ -0,0 +1,29 @@
+--- Makefile.global	2018-08-06 02:21:37.865065005 -0500
++++ Makefile.global.new	2018-08-06 02:30:17.063261754 -0500
+@@ -153,16 +153,16 @@
+ PG_CONFIG = pg_config
+ endif
+ 
+-bindir := $(shell $(PG_CONFIG) --bindir)
+-datadir := $(shell $(PG_CONFIG) --sharedir)
+-sysconfdir := $(shell $(PG_CONFIG) --sysconfdir)
+-libdir := $(shell $(PG_CONFIG) --libdir)
+-pkglibdir := $(shell $(PG_CONFIG) --pkglibdir)
+-includedir := $(shell $(PG_CONFIG) --includedir)
+-pkgincludedir := $(shell $(PG_CONFIG) --pkgincludedir)
+-mandir := $(shell $(PG_CONFIG) --mandir)
+-docdir := $(shell $(PG_CONFIG) --docdir)
+-localedir := $(shell $(PG_CONFIG) --localedir)
++bindir := $(PREFIX)/bin
++datadir := $(PREFIX)/share
++sysconfdir := $(PREFIX)/etc
++libdir := $(PREFIX)/lib
++pkglibdir := $(PREFIX)/lib
++includedir := $(PREFIX)/include
++pkgincludedir := @NIX_POSTGRES_INCLUDE@
++mandir := $(PREFIX)/share/man
++docdir := $(PREFIX)/share/doc
++localedir := $(PREFIX)/share/locale
+ 
+ endif # PGXS
+ 
