From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixpkgs: reorganize the postgresql extensions
Date: Sat, 19 Jan 2019 22:22:00 +0000
Message-ID: <54344.patch.d2f564694a82@nixpkgs.nixlore.dev>
In-Reply-To: <54344@nixpkgs.nixlore.dev>
References: <54344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54344/commits/d2f564694a82361fae59e2f9d22f220c214f00cc
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a backwards compatible change; it mostly puts all the extensions
for postgresql in a common directory to keep them isolated.

It also moves a few things that /were not/ extensions out into other parts of
the filesystem namespace; namely the postgresql_jdbc and psqlodbc libraries
were moved under development/java-modules and development/libraries,
respectively. Because these libraries use the libpq postgresql client drivers,
they're less sensitive to underlying version changes anyway (since the protocol
is relatively stable).

No attributes were renamed or harmed in the creation of this patch.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 .../java-modules/postgresql_jdbc/default.nix  | 26 ++++++++++
 .../libraries/psqlodbc/default.nix            | 21 ++++++++
 .../sql/postgresql/cstore_fdw/default.nix     | 32 ------------
 .../servers/sql/postgresql/ext/cstore_fdw.nix | 32 ++++++++++++
 pkgs/servers/sql/postgresql/ext/pg_cron.nix   | 31 +++++++++++
 pkgs/servers/sql/postgresql/ext/pg_hll.nix    | 31 +++++++++++
 pkgs/servers/sql/postgresql/ext/pg_repack.nix | 35 +++++++++++++
 .../sql/postgresql/ext/pg_similarity.nix      | 31 +++++++++++
 pkgs/servers/sql/postgresql/ext/pg_topn.nix   | 32 ++++++++++++
 pkgs/servers/sql/postgresql/ext/pgjwt.nix     | 29 +++++++++++
 pkgs/servers/sql/postgresql/ext/pgroonga.nix  | 30 +++++++++++
 pkgs/servers/sql/postgresql/ext/pgtap.nix     | 33 ++++++++++++
 pkgs/servers/sql/postgresql/ext/plv8.nix      | 38 ++++++++++++++
 .../sql/postgresql/ext/timescaledb.nix        | 51 +++++++++++++++++++
 .../sql/postgresql/ext/tsearch_extras.nix     | 29 +++++++++++
 pkgs/servers/sql/postgresql/jdbc/default.nix  | 26 ----------
 .../sql/postgresql/pg_cron/default.nix        | 31 -----------
 .../servers/sql/postgresql/pg_hll/default.nix | 31 -----------
 .../sql/postgresql/pg_repack/default.nix      | 35 -------------
 .../sql/postgresql/pg_similarity/default.nix  | 31 -----------
 pkgs/servers/sql/postgresql/pgjwt/default.nix | 29 -----------
 .../sql/postgresql/pgroonga/default.nix       | 30 -----------
 pkgs/servers/sql/postgresql/pgtap/default.nix | 33 ------------
 pkgs/servers/sql/postgresql/plv8/default.nix  | 38 --------------
 .../sql/postgresql/psqlodbc/default.nix       | 21 --------
 .../sql/postgresql/timescaledb/default.nix    | 51 -------------------
 pkgs/servers/sql/postgresql/topn/default.nix  | 32 ------------
 .../sql/postgresql/tsearch_extras/default.nix | 29 -----------
 pkgs/top-level/all-packages.nix               | 51 ++++++++++---------
 29 files changed, 476 insertions(+), 473 deletions(-)
 create mode 100644 pkgs/development/java-modules/postgresql_jdbc/default.nix
 create mode 100644 pkgs/development/libraries/psqlodbc/default.nix
 delete mode 100644 pkgs/servers/sql/postgresql/cstore_fdw/default.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/cstore_fdw.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_cron.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_hll.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_repack.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_similarity.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_topn.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/pgjwt.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/pgroonga.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/pgtap.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/plv8.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/timescaledb.nix
 create mode 100644 pkgs/servers/sql/postgresql/ext/tsearch_extras.nix
 delete mode 100644 pkgs/servers/sql/postgresql/jdbc/default.nix
 delete mode 100644 pkgs/servers/sql/postgresql/pg_cron/default.nix
 delete mode 100644 pkgs/servers/sql/postgresql/pg_hll/default.nix
 delete mode 100644 pkgs/servers/sql/postgresql/pg_repack/default.nix
 delete mode 100644 pkgs/servers/sql/postgresql/pg_similarity/default.nix
 delete mode 100644 pkgs/servers/sql/postgresql/pgjwt/default.nix
 delete mode 100644 pkgs/servers/sql/postgresql/pgroonga/default.nix
 delete mode 100644 pkgs/servers/sql/postgresql/pgtap/default.nix
 delete mode 100644 pkgs/servers/sql/postgresql/plv8/default.nix
 delete mode 100644 pkgs/servers/sql/postgresql/psqlodbc/default.nix
 delete mode 100644 pkgs/servers/sql/postgresql/timescaledb/default.nix
 delete mode 100644 pkgs/servers/sql/postgresql/topn/default.nix
 delete mode 100644 pkgs/servers/sql/postgresql/tsearch_extras/default.nix

diff --git a/pkgs/development/java-modules/postgresql_jdbc/default.nix b/pkgs/development/java-modules/postgresql_jdbc/default.nix
new file mode 100644
index 000000000000..c67d72705482
--- /dev/null
+++ b/pkgs/development/java-modules/postgresql_jdbc/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchMavenArtifact }:
+
+stdenv.mkDerivation rec {
+  name = "postgresql-jdbc-${version}";
+  version = "42.2.5";
+
+  src = fetchMavenArtifact {
+    artifactId = "postgresql";
+    groupId = "org.postgresql";
+    sha256 = "1p0cbb7ka41xxipzjy81hmcndkqynav22xyipkg7qdqrqvw4dykz";
+    inherit version;
+  };
+
+  phases = [ "installPhase" ];
+
+  installPhase = ''
+    install -m444 -D $src/share/java/*postgresql-${version}.jar $out/share/java/postgresql-jdbc.jar
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://jdbc.postgresql.org/;
+    description = "JDBC driver for PostgreSQL allowing Java programs to connect to a PostgreSQL database";
+    license = licenses.bsd2;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/psqlodbc/default.nix b/pkgs/development/libraries/psqlodbc/default.nix
new file mode 100644
index 000000000000..2364e0913bc8
--- /dev/null
+++ b/pkgs/development/libraries/psqlodbc/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchurl, libiodbc, postgresql, openssl }:
+
+stdenv.mkDerivation rec {
+  name = "psqlodbc-09.01.0200";
+
+  src = fetchurl {
+    url = "https://ftp.postgresql.org/pub/odbc/versions/src/${name}.tar.gz";
+    sha256 = "0b4w1ahfpp34jpscfk2kv9050lh3xl9pvcysqvaigkcd0vsk1hl9";
+  };
+
+  buildInputs = [ libiodbc postgresql openssl ];
+
+  configureFlags = [ "--with-iodbc=${libiodbc}" ];
+
+  meta = with stdenv.lib; {
+    homepage = http://psqlodbc.projects.postgresql.org/;
+    description = "ODBC driver for PostgreSQL";
+    license = licenses.lgpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/cstore_fdw/default.nix b/pkgs/servers/sql/postgresql/cstore_fdw/default.nix
deleted file mode 100644
index a6e2c590f385..000000000000
--- a/pkgs/servers/sql/postgresql/cstore_fdw/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ stdenv, fetchFromGitHub, postgresql, protobufc }:
-
-stdenv.mkDerivation rec {
-  name = "cstore_fdw-${version}";
-  version = "1.6.2";
-
-  nativeBuildInputs = [ protobufc ];
-  buildInputs = [ postgresql ];
-
-  src = fetchFromGitHub {
-    owner  = "citusdata";
-    repo   = "cstore_fdw";
-    rev    = "refs/tags/v${version}";
-    sha256 = "0kdmzpbhhjdg4p6i5963h7qbs88jzgpqc52gz450h7hwb9ckpv74";
-  };
-
-  installPhase = ''
-    mkdir -p $out/{lib,share/extension}
-
-    cp *.so      $out/lib
-    cp *.sql     $out/share/extension
-    cp *.control $out/share/extension
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Columnar storage for PostgreSQL";
-    homepage    = https://www.citusdata.com/;
-    maintainers = with maintainers; [ thoughtpolice ];
-    platforms   = platforms.linux;
-    license     = licenses.asl20;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix b/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix
new file mode 100644
index 000000000000..a6e2c590f385
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/cstore_fdw.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchFromGitHub, postgresql, protobufc }:
+
+stdenv.mkDerivation rec {
+  name = "cstore_fdw-${version}";
+  version = "1.6.2";
+
+  nativeBuildInputs = [ protobufc ];
+  buildInputs = [ postgresql ];
+
+  src = fetchFromGitHub {
+    owner  = "citusdata";
+    repo   = "cstore_fdw";
+    rev    = "refs/tags/v${version}";
+    sha256 = "0kdmzpbhhjdg4p6i5963h7qbs88jzgpqc52gz450h7hwb9ckpv74";
+  };
+
+  installPhase = ''
+    mkdir -p $out/{lib,share/extension}
+
+    cp *.so      $out/lib
+    cp *.sql     $out/share/extension
+    cp *.control $out/share/extension
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Columnar storage for PostgreSQL";
+    homepage    = https://www.citusdata.com/;
+    maintainers = with maintainers; [ thoughtpolice ];
+    platforms   = platforms.linux;
+    license     = licenses.asl20;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_cron.nix b/pkgs/servers/sql/postgresql/ext/pg_cron.nix
new file mode 100644
index 000000000000..959c2c382524
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_cron.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  name = "pg_cron-${version}";
+  version = "1.1.2";
+
+  buildInputs = [ postgresql ];
+
+  src = fetchFromGitHub {
+    owner  = "citusdata";
+    repo   = "pg_cron";
+    rev    = "refs/tags/v${version}";
+    sha256 = "0n74dx1wkg9qxvjhnx03028465ap3p97v2kzqww833dws1wqk5m1";
+  };
+
+  installPhase = ''
+    mkdir -p $out/{lib,share/extension}
+
+    cp *.so      $out/lib
+    cp *.sql     $out/share/extension
+    cp *.control $out/share/extension
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Run Cron jobs through PostgreSQL";
+    homepage    = https://www.citusdata.com/;
+    maintainers = with maintainers; [ thoughtpolice ];
+    platforms   = platforms.linux;
+    license     = licenses.postgresql;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_hll.nix b/pkgs/servers/sql/postgresql/ext/pg_hll.nix
new file mode 100644
index 000000000000..f91a8b1bf252
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_hll.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  name = "pg_hll-${version}";
+  version = "2.12";
+
+  buildInputs = [ postgresql ];
+
+  src = fetchFromGitHub {
+    owner  = "citusdata";
+    repo   = "postgresql-hll";
+    rev    = "refs/tags/v${version}";
+    sha256 = "1jdc9gjqc3dkjxv855q1p594j0awhrrymrcqnl5vw5vx2ny3bpgn";
+  };
+
+  installPhase = ''
+    mkdir -p $out/{lib,share/extension}
+
+    cp *.so      $out/lib
+    cp *.sql     $out/share/extension
+    cp *.control $out/share/extension
+  '';
+
+  meta = with stdenv.lib; {
+    description = "HyperLogLog for PostgreSQL";
+    homepage    = https://www.citusdata.com/;
+    maintainers = with maintainers; [ thoughtpolice ];
+    platforms   = platforms.linux;
+    license     = licenses.asl20;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_repack.nix b/pkgs/servers/sql/postgresql/ext/pg_repack.nix
new file mode 100644
index 000000000000..14f71b1e2b3b
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_repack.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub, postgresql, openssl, zlib, readline }:
+
+stdenv.mkDerivation rec {
+  name = "pg_repack-${version}";
+  version = "1.4.4";
+
+  buildInputs = [ postgresql openssl zlib readline ];
+
+  src = fetchFromGitHub {
+    owner  = "reorg";
+    repo   = "pg_repack";
+    rev    = "refs/tags/ver_${version}";
+    sha256 = "0ynsmsxfkcp82ccpz2nrgg8wiil8yxqigvw6425lx8v80h5lszbw";
+  };
+
+  installPhase = ''
+    install -D bin/pg_repack -t $out/bin/
+    install -D lib/pg_repack.so -t $out/lib/
+    install -D lib/{pg_repack--${version}.sql,pg_repack.control} -t $out/share/extension
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Reorganize tables in PostgreSQL databases with minimal locks";
+    longDescription = ''
+      pg_repack is a PostgreSQL extension which lets you remove bloat from tables and indexes, and optionally restore
+      the physical order of clustered indexes. Unlike CLUSTER and VACUUM FULL it works online, without holding an
+      exclusive lock on the processed tables during processing. pg_repack is efficient to boot,
+      with performance comparable to using CLUSTER directly.
+    '';
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ danbst ];
+    inherit (postgresql.meta) platforms;
+    inherit (src.meta) homepage;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_similarity.nix b/pkgs/servers/sql/postgresql/ext/pg_similarity.nix
new file mode 100644
index 000000000000..32945c9fa62b
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_similarity.nix
@@ -0,0 +1,31 @@
+{ stdenv, lib, fetchFromGitHub, gcc, postgresql }:
+
+stdenv.mkDerivation {
+
+  name = "pg_similarity-1.0";
+  src = fetchFromGitHub {
+    owner = "eulerto";
+    repo = "pg_similarity";
+    rev = "be1a8b08c8716e59b89982557da9ea68cdf868c5";
+    sha256 = "1z4v4r2yccdr8kz3935fnk1bc5vj0qj0apscldyap4wxlyi89xim";
+  };
+
+  buildInputs = [ postgresql gcc ];
+  buildPhase = "USE_PGXS=1 make";
+  installPhase = ''
+    mkdir -p $out/bin   # for buildEnv to setup proper symlinks
+    install -D pg_similarity.so -t $out/lib/
+    install -D ./{pg_similarity--unpackaged--1.0.sql,pg_similarity--1.0.sql,pg_similarity.control} -t $out/share/extension
+  '';
+
+  meta = {
+    description = ''
+       pg_similarity is an extension to support similarity queries on PostgreSQL. The implementation
+       is tightly integrated in the RDBMS in the sense that it defines operators so instead of the traditional
+       operators (= and <>) you can use ~~~ and ~!~ (any of these operators represents a similarity function).
+    '';
+    platforms = stdenv.lib.platforms.linux;
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ danbst ];
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/pg_topn.nix b/pkgs/servers/sql/postgresql/ext/pg_topn.nix
new file mode 100644
index 000000000000..dae30aadabd0
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_topn.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchFromGitHub, postgresql, protobufc }:
+
+stdenv.mkDerivation rec {
+  name = "pg_topn-${version}";
+  version = "2.2.0";
+
+  nativeBuildInputs = [ protobufc ];
+  buildInputs = [ postgresql ];
+
+  src = fetchFromGitHub {
+    owner  = "citusdata";
+    repo   = "postgresql-topn";
+    rev    = "refs/tags/v${version}";
+    sha256 = "1i5fn517mdvzfhlcj7fh4z0iniynanshcn7kzhsq19sgci0g31fr";
+  };
+
+  installPhase = ''
+    mkdir -p $out/{lib,share/extension}
+
+    cp *.so      $out/lib
+    cp *.sql     $out/share/extension
+    cp *.control $out/share/extension
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Efficient querying of 'top values' for PostgreSQL";
+    homepage    = https://www.citusdata.com/;
+    maintainers = with maintainers; [ thoughtpolice ];
+    platforms   = platforms.linux;
+    license     = licenses.agpl3;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/pgjwt.nix b/pkgs/servers/sql/postgresql/ext/pgjwt.nix
new file mode 100644
index 000000000000..ab7ba8943a7b
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pgjwt.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, postgresql }:
+
+stdenv.mkDerivation rec {
+  name    = "pgjwt-${version}";
+  version = "unstable-2017-04-24";
+
+  src = fetchFromGitHub {
+    owner  = "michelp";
+    repo   = "pgjwt";
+    rev    = "546a2911027b716586e241be7fd4c6f1785237cd";
+    sha256 = "1riz0xvwb6y02j0fljbr9hcbqb2jqs4njlivmavy9ysbcrrv1vrf";
+  };
+
+  buildPhase = ":";
+  installPhase = ''
+    mkdir -p $out/bin  # current postgresql extension mechanism in nixos requires bin directory
+    mkdir -p $out/share/extension
+    cp pg*sql *.control $out/share/extension
+  '';
+
+  meta = with stdenv.lib; {
+    description = "PostgreSQL implementation of JSON Web Tokens";
+    longDescription = ''
+      sign() and verify() functions to create and verify JSON Web Tokens.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [spinus];
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/pgroonga.nix b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
new file mode 100644
index 000000000000..8a185990725f
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl, pkgconfig, postgresql, msgpack, groonga }:
+
+stdenv.mkDerivation rec {
+  name = "pgroonga-${version}";
+  version = "2.1.7";
+
+  src = fetchurl {
+    url = "https://packages.groonga.org/source/pgroonga/${name}.tar.gz";
+    sha256 = "1mpns28f5hk528i5x7rkj9jp3qdhxmicmz13aj4lzlwa8yssx9ws";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ postgresql msgpack groonga ];
+
+  makeFlags = [ "HAVE_MSGPACK=1" ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -D pgroonga.so -t $out/lib/
+    install -D ./{pgroonga-*.sql,pgroonga.control} -t $out/share/extension
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A PostgreSQL extension to use Groonga as the index";
+    longDescription = "PGroonga is a PostgreSQL extension to use Groonga as the index. PostgreSQL supports full text search against languages that use only alphabet and digit. It means that PostgreSQL doesn't support full text search against Japanese, Chinese and so on. You can use super fast full text search feature against all languages by installing PGroonga into your PostgreSQL.";
+    homepage = https://pgroonga.github.io/;
+    license = licenses.postgresql;
+    maintainers = with maintainers; [ DerTim1 ];
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/pgtap.nix b/pkgs/servers/sql/postgresql/ext/pgtap.nix
new file mode 100644
index 000000000000..6386049be395
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pgtap.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchFromGitHub, postgresql, perl, perlPackages, which }:
+
+stdenv.mkDerivation rec {
+  name = "pgtap-${version}";
+  version = "0.99.0";
+
+  src = fetchFromGitHub {
+    owner = "theory";
+    repo = "pgtap";
+    rev = "v${version}";
+    sha256 = "0xakjlbb99mgd8za6m0xa6n3s5fhif217iip6b3aywqw7nh1j6nv";
+  };
+
+  nativeBuildInputs = [ postgresql perl perlPackages.TAPParserSourceHandlerpgTAP which ];
+
+  installPhase = ''
+    install -D {sql/pgtap--${version}.sql,pgtap.control} -t $out/share/extension
+  '';
+
+  meta = with stdenv.lib; {
+    description = "pgTAP is a unit testing framework for PostgreSQL";
+    longDescription = ''
+      pgTAP is a unit testing framework for PostgreSQL written in PL/pgSQL and PL/SQL.
+      It includes a comprehensive collection of TAP-emitting assertion functions,
+      as well as the ability to integrate with other TAP-emitting test frameworks.
+      It can also be used in the xUnit testing style.
+    '';
+    maintainers = with maintainers; [ willibutz ];
+    homepage = https://pgtap.org;
+    inherit (postgresql.meta) platforms;
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/plv8.nix b/pkgs/servers/sql/postgresql/ext/plv8.nix
new file mode 100644
index 000000000000..dae3b2fd1af1
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/plv8.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchFromGitHub, v8, perl, postgresql }:
+
+stdenv.mkDerivation rec {
+  name = "plv8-${version}";
+  version = "2.3.8";
+
+  nativeBuildInputs = [ perl ];
+  buildInputs = [ v8 postgresql ];
+
+  src = fetchFromGitHub {
+    owner = "plv8";
+    repo = "plv8";
+    rev = "v${version}";
+    sha256 = "0hrmn1zzzdf52zwldg6axv57p0f3b279l9s8lbpijcv60fqrzx16";
+  };
+
+  makeFlags = [ "--makefile=Makefile.shared" ];
+
+  preConfigure = ''
+    patchShebangs ./generate_upgrade.sh
+  '';
+
+  buildPhase = "make -f Makefile.shared all";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -D plv8*.so                                        -t $out/lib
+    install -D {plls,plcoffee,plv8}{--${version}.sql,.control} -t $out/share/extension
+  '';
+
+  meta = with stdenv.lib; {
+    description = "PL/v8 - A Procedural Language in JavaScript powered by V8";
+    homepage = https://pgxn.org/dist/plv8/;
+    maintainers = with maintainers; [ volth ];
+    platforms = platforms.linux;
+    license = licenses.postgresql;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
new file mode 100644
index 000000000000..3c53054ba7de
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
@@ -0,0 +1,51 @@
+{ stdenv, fetchFromGitHub, cmake, postgresql, openssl }:
+
+# # To enable on NixOS:
+# config.services.postgresql = {
+#   extraPlugins = [ pkgs.timescaledb ];
+#   extraConfig = "shared_preload_libraries = 'timescaledb'";
+# }
+
+stdenv.mkDerivation rec {
+  name = "timescaledb-${version}";
+  version = "1.0.0";
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ postgresql openssl ];
+
+  src = fetchFromGitHub {
+    owner  = "timescale";
+    repo   = "timescaledb";
+    rev    = "refs/tags/${version}";
+    sha256 = "1359jc0dw8q3f0iipqfadzs8lvri9qa5w59ziz00x1d09ppw2q40";
+  };
+
+  # Fix the install phase which tries to install into the pgsql extension dir,
+  # and cannot be manually overridden. This is rather fragile but works OK.
+  patchPhase = ''
+    for x in CMakeLists.txt sql/CMakeLists.txt; do
+      substituteInPlace "$x" \
+        --replace 'DESTINATION "''${PG_SHAREDIR}/extension"' "DESTINATION \"$out/share/extension\""
+    done
+
+    for x in src/CMakeLists.txt src/loader/CMakeLists.txt; do
+      substituteInPlace "$x" \
+        --replace 'DESTINATION ''${PG_PKGLIBDIR}' "DESTINATION \"$out/lib\""
+    done
+  '';
+
+  postInstall = ''
+    # work around an annoying bug, by creating $out/bin, so buildEnv doesn't freak out later
+    # see https://github.com/NixOS/nixpkgs/issues/22653
+
+    mkdir -p $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Scales PostgreSQL for time-series data via automatic partitioning across time and space";
+    homepage    = https://www.timescale.com/;
+    maintainers = with maintainers; [ volth ];
+    platforms   = platforms.linux;
+    license     = licenses.asl20;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/ext/tsearch_extras.nix b/pkgs/servers/sql/postgresql/ext/tsearch_extras.nix
new file mode 100644
index 000000000000..b43a9c51be0c
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/tsearch_extras.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, pkgconfig, postgresql }:
+
+stdenv.mkDerivation rec {
+  name = "tsearch-extras-${version}";
+  version = "0.4";
+
+  src = fetchFromGitHub {
+    owner  = "zulip";
+    repo   = "tsearch_extras";
+    rev    = "84e78f00931c4ef261d98197d6b5d94fc141f742"; # no release tag?
+    sha256 = "18j0saqblg3jhrz38splk173xjwdf32c67ymm18m8n5y94h8d2ba";
+  };
+
+  nativenativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ postgresql ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -D tsearch_extras.so -t $out/lib/
+    install -D ./{tsearch_extras--1.0.sql,tsearch_extras.control} -t $out/share/extension
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Provides a few PostgreSQL functions for a lower-level data full text search";
+    homepage = https://github.com/zulip/tsearch_extras/;
+    license = licenses.postgresql;
+    maintainers = with maintainers; [ DerTim1 ];
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/jdbc/default.nix b/pkgs/servers/sql/postgresql/jdbc/default.nix
deleted file mode 100644
index c67d72705482..000000000000
--- a/pkgs/servers/sql/postgresql/jdbc/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ stdenv, fetchMavenArtifact }:
-
-stdenv.mkDerivation rec {
-  name = "postgresql-jdbc-${version}";
-  version = "42.2.5";
-
-  src = fetchMavenArtifact {
-    artifactId = "postgresql";
-    groupId = "org.postgresql";
-    sha256 = "1p0cbb7ka41xxipzjy81hmcndkqynav22xyipkg7qdqrqvw4dykz";
-    inherit version;
-  };
-
-  phases = [ "installPhase" ];
-
-  installPhase = ''
-    install -m444 -D $src/share/java/*postgresql-${version}.jar $out/share/java/postgresql-jdbc.jar
-  '';
-
-  meta = with stdenv.lib; {
-    homepage = https://jdbc.postgresql.org/;
-    description = "JDBC driver for PostgreSQL allowing Java programs to connect to a PostgreSQL database";
-    license = licenses.bsd2;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/pg_cron/default.nix b/pkgs/servers/sql/postgresql/pg_cron/default.nix
deleted file mode 100644
index 959c2c382524..000000000000
--- a/pkgs/servers/sql/postgresql/pg_cron/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, fetchFromGitHub, postgresql }:
-
-stdenv.mkDerivation rec {
-  name = "pg_cron-${version}";
-  version = "1.1.2";
-
-  buildInputs = [ postgresql ];
-
-  src = fetchFromGitHub {
-    owner  = "citusdata";
-    repo   = "pg_cron";
-    rev    = "refs/tags/v${version}";
-    sha256 = "0n74dx1wkg9qxvjhnx03028465ap3p97v2kzqww833dws1wqk5m1";
-  };
-
-  installPhase = ''
-    mkdir -p $out/{lib,share/extension}
-
-    cp *.so      $out/lib
-    cp *.sql     $out/share/extension
-    cp *.control $out/share/extension
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Run Cron jobs through PostgreSQL";
-    homepage    = https://www.citusdata.com/;
-    maintainers = with maintainers; [ thoughtpolice ];
-    platforms   = platforms.linux;
-    license     = licenses.postgresql;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/pg_hll/default.nix b/pkgs/servers/sql/postgresql/pg_hll/default.nix
deleted file mode 100644
index f91a8b1bf252..000000000000
--- a/pkgs/servers/sql/postgresql/pg_hll/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, fetchFromGitHub, postgresql }:
-
-stdenv.mkDerivation rec {
-  name = "pg_hll-${version}";
-  version = "2.12";
-
-  buildInputs = [ postgresql ];
-
-  src = fetchFromGitHub {
-    owner  = "citusdata";
-    repo   = "postgresql-hll";
-    rev    = "refs/tags/v${version}";
-    sha256 = "1jdc9gjqc3dkjxv855q1p594j0awhrrymrcqnl5vw5vx2ny3bpgn";
-  };
-
-  installPhase = ''
-    mkdir -p $out/{lib,share/extension}
-
-    cp *.so      $out/lib
-    cp *.sql     $out/share/extension
-    cp *.control $out/share/extension
-  '';
-
-  meta = with stdenv.lib; {
-    description = "HyperLogLog for PostgreSQL";
-    homepage    = https://www.citusdata.com/;
-    maintainers = with maintainers; [ thoughtpolice ];
-    platforms   = platforms.linux;
-    license     = licenses.asl20;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/pg_repack/default.nix b/pkgs/servers/sql/postgresql/pg_repack/default.nix
deleted file mode 100644
index 14f71b1e2b3b..000000000000
--- a/pkgs/servers/sql/postgresql/pg_repack/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ stdenv, fetchFromGitHub, postgresql, openssl, zlib, readline }:
-
-stdenv.mkDerivation rec {
-  name = "pg_repack-${version}";
-  version = "1.4.4";
-
-  buildInputs = [ postgresql openssl zlib readline ];
-
-  src = fetchFromGitHub {
-    owner  = "reorg";
-    repo   = "pg_repack";
-    rev    = "refs/tags/ver_${version}";
-    sha256 = "0ynsmsxfkcp82ccpz2nrgg8wiil8yxqigvw6425lx8v80h5lszbw";
-  };
-
-  installPhase = ''
-    install -D bin/pg_repack -t $out/bin/
-    install -D lib/pg_repack.so -t $out/lib/
-    install -D lib/{pg_repack--${version}.sql,pg_repack.control} -t $out/share/extension
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Reorganize tables in PostgreSQL databases with minimal locks";
-    longDescription = ''
-      pg_repack is a PostgreSQL extension which lets you remove bloat from tables and indexes, and optionally restore
-      the physical order of clustered indexes. Unlike CLUSTER and VACUUM FULL it works online, without holding an
-      exclusive lock on the processed tables during processing. pg_repack is efficient to boot,
-      with performance comparable to using CLUSTER directly.
-    '';
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ danbst ];
-    inherit (postgresql.meta) platforms;
-    inherit (src.meta) homepage;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/pg_similarity/default.nix b/pkgs/servers/sql/postgresql/pg_similarity/default.nix
deleted file mode 100644
index 32945c9fa62b..000000000000
--- a/pkgs/servers/sql/postgresql/pg_similarity/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, gcc, postgresql }:
-
-stdenv.mkDerivation {
-
-  name = "pg_similarity-1.0";
-  src = fetchFromGitHub {
-    owner = "eulerto";
-    repo = "pg_similarity";
-    rev = "be1a8b08c8716e59b89982557da9ea68cdf868c5";
-    sha256 = "1z4v4r2yccdr8kz3935fnk1bc5vj0qj0apscldyap4wxlyi89xim";
-  };
-
-  buildInputs = [ postgresql gcc ];
-  buildPhase = "USE_PGXS=1 make";
-  installPhase = ''
-    mkdir -p $out/bin   # for buildEnv to setup proper symlinks
-    install -D pg_similarity.so -t $out/lib/
-    install -D ./{pg_similarity--unpackaged--1.0.sql,pg_similarity--1.0.sql,pg_similarity.control} -t $out/share/extension
-  '';
-
-  meta = {
-    description = ''
-       pg_similarity is an extension to support similarity queries on PostgreSQL. The implementation
-       is tightly integrated in the RDBMS in the sense that it defines operators so instead of the traditional
-       operators (= and <>) you can use ~~~ and ~!~ (any of these operators represents a similarity function).
-    '';
-    platforms = stdenv.lib.platforms.linux;
-    license = stdenv.lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ danbst ];
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/pgjwt/default.nix b/pkgs/servers/sql/postgresql/pgjwt/default.nix
deleted file mode 100644
index ab7ba8943a7b..000000000000
--- a/pkgs/servers/sql/postgresql/pgjwt/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchFromGitHub, postgresql }:
-
-stdenv.mkDerivation rec {
-  name    = "pgjwt-${version}";
-  version = "unstable-2017-04-24";
-
-  src = fetchFromGitHub {
-    owner  = "michelp";
-    repo   = "pgjwt";
-    rev    = "546a2911027b716586e241be7fd4c6f1785237cd";
-    sha256 = "1riz0xvwb6y02j0fljbr9hcbqb2jqs4njlivmavy9ysbcrrv1vrf";
-  };
-
-  buildPhase = ":";
-  installPhase = ''
-    mkdir -p $out/bin  # current postgresql extension mechanism in nixos requires bin directory
-    mkdir -p $out/share/extension
-    cp pg*sql *.control $out/share/extension
-  '';
-
-  meta = with stdenv.lib; {
-    description = "PostgreSQL implementation of JSON Web Tokens";
-    longDescription = ''
-      sign() and verify() functions to create and verify JSON Web Tokens.
-    '';
-    license = licenses.mit;
-    maintainers = with maintainers; [spinus];
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/pgroonga/default.nix b/pkgs/servers/sql/postgresql/pgroonga/default.nix
deleted file mode 100644
index 8a185990725f..000000000000
--- a/pkgs/servers/sql/postgresql/pgroonga/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, postgresql, msgpack, groonga }:
-
-stdenv.mkDerivation rec {
-  name = "pgroonga-${version}";
-  version = "2.1.7";
-
-  src = fetchurl {
-    url = "https://packages.groonga.org/source/pgroonga/${name}.tar.gz";
-    sha256 = "1mpns28f5hk528i5x7rkj9jp3qdhxmicmz13aj4lzlwa8yssx9ws";
-  };
-
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ postgresql msgpack groonga ];
-
-  makeFlags = [ "HAVE_MSGPACK=1" ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    install -D pgroonga.so -t $out/lib/
-    install -D ./{pgroonga-*.sql,pgroonga.control} -t $out/share/extension
-  '';
-
-  meta = with stdenv.lib; {
-    description = "A PostgreSQL extension to use Groonga as the index";
-    longDescription = "PGroonga is a PostgreSQL extension to use Groonga as the index. PostgreSQL supports full text search against languages that use only alphabet and digit. It means that PostgreSQL doesn't support full text search against Japanese, Chinese and so on. You can use super fast full text search feature against all languages by installing PGroonga into your PostgreSQL.";
-    homepage = https://pgroonga.github.io/;
-    license = licenses.postgresql;
-    maintainers = with maintainers; [ DerTim1 ];
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/pgtap/default.nix b/pkgs/servers/sql/postgresql/pgtap/default.nix
deleted file mode 100644
index 6386049be395..000000000000
--- a/pkgs/servers/sql/postgresql/pgtap/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ stdenv, fetchFromGitHub, postgresql, perl, perlPackages, which }:
-
-stdenv.mkDerivation rec {
-  name = "pgtap-${version}";
-  version = "0.99.0";
-
-  src = fetchFromGitHub {
-    owner = "theory";
-    repo = "pgtap";
-    rev = "v${version}";
-    sha256 = "0xakjlbb99mgd8za6m0xa6n3s5fhif217iip6b3aywqw7nh1j6nv";
-  };
-
-  nativeBuildInputs = [ postgresql perl perlPackages.TAPParserSourceHandlerpgTAP which ];
-
-  installPhase = ''
-    install -D {sql/pgtap--${version}.sql,pgtap.control} -t $out/share/extension
-  '';
-
-  meta = with stdenv.lib; {
-    description = "pgTAP is a unit testing framework for PostgreSQL";
-    longDescription = ''
-      pgTAP is a unit testing framework for PostgreSQL written in PL/pgSQL and PL/SQL.
-      It includes a comprehensive collection of TAP-emitting assertion functions,
-      as well as the ability to integrate with other TAP-emitting test frameworks.
-      It can also be used in the xUnit testing style.
-    '';
-    maintainers = with maintainers; [ willibutz ];
-    homepage = https://pgtap.org;
-    inherit (postgresql.meta) platforms;
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/plv8/default.nix b/pkgs/servers/sql/postgresql/plv8/default.nix
deleted file mode 100644
index dae3b2fd1af1..000000000000
--- a/pkgs/servers/sql/postgresql/plv8/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ stdenv, fetchFromGitHub, v8, perl, postgresql }:
-
-stdenv.mkDerivation rec {
-  name = "plv8-${version}";
-  version = "2.3.8";
-
-  nativeBuildInputs = [ perl ];
-  buildInputs = [ v8 postgresql ];
-
-  src = fetchFromGitHub {
-    owner = "plv8";
-    repo = "plv8";
-    rev = "v${version}";
-    sha256 = "0hrmn1zzzdf52zwldg6axv57p0f3b279l9s8lbpijcv60fqrzx16";
-  };
-
-  makeFlags = [ "--makefile=Makefile.shared" ];
-
-  preConfigure = ''
-    patchShebangs ./generate_upgrade.sh
-  '';
-
-  buildPhase = "make -f Makefile.shared all";
-
-  installPhase = ''
-    mkdir -p $out/bin
-    install -D plv8*.so                                        -t $out/lib
-    install -D {plls,plcoffee,plv8}{--${version}.sql,.control} -t $out/share/extension
-  '';
-
-  meta = with stdenv.lib; {
-    description = "PL/v8 - A Procedural Language in JavaScript powered by V8";
-    homepage = https://pgxn.org/dist/plv8/;
-    maintainers = with maintainers; [ volth ];
-    platforms = platforms.linux;
-    license = licenses.postgresql;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/psqlodbc/default.nix b/pkgs/servers/sql/postgresql/psqlodbc/default.nix
deleted file mode 100644
index 2364e0913bc8..000000000000
--- a/pkgs/servers/sql/postgresql/psqlodbc/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ stdenv, fetchurl, libiodbc, postgresql, openssl }:
-
-stdenv.mkDerivation rec {
-  name = "psqlodbc-09.01.0200";
-
-  src = fetchurl {
-    url = "https://ftp.postgresql.org/pub/odbc/versions/src/${name}.tar.gz";
-    sha256 = "0b4w1ahfpp34jpscfk2kv9050lh3xl9pvcysqvaigkcd0vsk1hl9";
-  };
-
-  buildInputs = [ libiodbc postgresql openssl ];
-
-  configureFlags = [ "--with-iodbc=${libiodbc}" ];
-
-  meta = with stdenv.lib; {
-    homepage = http://psqlodbc.projects.postgresql.org/;
-    description = "ODBC driver for PostgreSQL";
-    license = licenses.lgpl2;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/timescaledb/default.nix b/pkgs/servers/sql/postgresql/timescaledb/default.nix
deleted file mode 100644
index 3c53054ba7de..000000000000
--- a/pkgs/servers/sql/postgresql/timescaledb/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ stdenv, fetchFromGitHub, cmake, postgresql, openssl }:
-
-# # To enable on NixOS:
-# config.services.postgresql = {
-#   extraPlugins = [ pkgs.timescaledb ];
-#   extraConfig = "shared_preload_libraries = 'timescaledb'";
-# }
-
-stdenv.mkDerivation rec {
-  name = "timescaledb-${version}";
-  version = "1.0.0";
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ postgresql openssl ];
-
-  src = fetchFromGitHub {
-    owner  = "timescale";
-    repo   = "timescaledb";
-    rev    = "refs/tags/${version}";
-    sha256 = "1359jc0dw8q3f0iipqfadzs8lvri9qa5w59ziz00x1d09ppw2q40";
-  };
-
-  # Fix the install phase which tries to install into the pgsql extension dir,
-  # and cannot be manually overridden. This is rather fragile but works OK.
-  patchPhase = ''
-    for x in CMakeLists.txt sql/CMakeLists.txt; do
-      substituteInPlace "$x" \
-        --replace 'DESTINATION "''${PG_SHAREDIR}/extension"' "DESTINATION \"$out/share/extension\""
-    done
-
-    for x in src/CMakeLists.txt src/loader/CMakeLists.txt; do
-      substituteInPlace "$x" \
-        --replace 'DESTINATION ''${PG_PKGLIBDIR}' "DESTINATION \"$out/lib\""
-    done
-  '';
-
-  postInstall = ''
-    # work around an annoying bug, by creating $out/bin, so buildEnv doesn't freak out later
-    # see https://github.com/NixOS/nixpkgs/issues/22653
-
-    mkdir -p $out/bin
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Scales PostgreSQL for time-series data via automatic partitioning across time and space";
-    homepage    = https://www.timescale.com/;
-    maintainers = with maintainers; [ volth ];
-    platforms   = platforms.linux;
-    license     = licenses.asl20;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/topn/default.nix b/pkgs/servers/sql/postgresql/topn/default.nix
deleted file mode 100644
index dae30aadabd0..000000000000
--- a/pkgs/servers/sql/postgresql/topn/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ stdenv, fetchFromGitHub, postgresql, protobufc }:
-
-stdenv.mkDerivation rec {
-  name = "pg_topn-${version}";
-  version = "2.2.0";
-
-  nativeBuildInputs = [ protobufc ];
-  buildInputs = [ postgresql ];
-
-  src = fetchFromGitHub {
-    owner  = "citusdata";
-    repo   = "postgresql-topn";
-    rev    = "refs/tags/v${version}";
-    sha256 = "1i5fn517mdvzfhlcj7fh4z0iniynanshcn7kzhsq19sgci0g31fr";
-  };
-
-  installPhase = ''
-    mkdir -p $out/{lib,share/extension}
-
-    cp *.so      $out/lib
-    cp *.sql     $out/share/extension
-    cp *.control $out/share/extension
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Efficient querying of 'top values' for PostgreSQL";
-    homepage    = https://www.citusdata.com/;
-    maintainers = with maintainers; [ thoughtpolice ];
-    platforms   = platforms.linux;
-    license     = licenses.agpl3;
-  };
-}
diff --git a/pkgs/servers/sql/postgresql/tsearch_extras/default.nix b/pkgs/servers/sql/postgresql/tsearch_extras/default.nix
deleted file mode 100644
index b43a9c51be0c..000000000000
--- a/pkgs/servers/sql/postgresql/tsearch_extras/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchFromGitHub, pkgconfig, postgresql }:
-
-stdenv.mkDerivation rec {
-  name = "tsearch-extras-${version}";
-  version = "0.4";
-
-  src = fetchFromGitHub {
-    owner  = "zulip";
-    repo   = "tsearch_extras";
-    rev    = "84e78f00931c4ef261d98197d6b5d94fc141f742"; # no release tag?
-    sha256 = "18j0saqblg3jhrz38splk173xjwdf32c67ymm18m8n5y94h8d2ba";
-  };
-
-  nativenativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ postgresql ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    install -D tsearch_extras.so -t $out/lib/
-    install -D ./{tsearch_extras--1.0.sql,tsearch_extras.control} -t $out/share/extension
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Provides a few PostgreSQL functions for a lower-level data full text search";
-    homepage = https://github.com/zulip/tsearch_extras/;
-    license = licenses.postgresql;
-    maintainers = with maintainers; [ DerTim1 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d9daaa2c0880..6c43ae2f354e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3211,17 +3211,36 @@ in
 
   pgf_graphics = callPackage ../tools/graphics/pgf { };
 
-  pgjwt = callPackage ../servers/sql/postgresql/pgjwt {};
 
-  cstore_fdw = callPackage ../servers/sql/postgresql/cstore_fdw {};
+  # postgresql extensions
 
-  pg_hll = callPackage ../servers/sql/postgresql/pg_hll {};
+  cstore_fdw = callPackage ../servers/sql/postgresql/ext/cstore_fdw.nix {};
 
-  pg_cron = callPackage ../servers/sql/postgresql/pg_cron {};
+  pg_cron = callPackage ../servers/sql/postgresql/ext/pg_cron.nix {};
 
-  pgtap = callPackage ../servers/sql/postgresql/pgtap {};
+  pg_hll = callPackage ../servers/sql/postgresql/ext/pg_hll.nix {};
 
-  pg_topn = callPackage ../servers/sql/postgresql/topn {};
+  pgjwt = callPackage ../servers/sql/postgresql/ext/pgjwt.nix {};
+
+  pg_repack = callPackage ../servers/sql/postgresql/ext/pg_repack.nix {};
+
+  pgroonga = callPackage ../servers/sql/postgresql/ext/pgroonga.nix {};
+
+  plv8 = callPackage ../servers/sql/postgresql/ext/plv8.nix {
+    v8 = callPackage ../development/libraries/v8/plv8_6_x.nix {
+      inherit (python2Packages) python;
+    };
+  };
+
+  pg_similarity = callPackage ../servers/sql/postgresql/ext/pg_similarity.nix {};
+
+  pgtap = callPackage ../servers/sql/postgresql/ext/pgtap.nix {};
+
+  pg_topn = callPackage ../servers/sql/postgresql/ext/pg_topn.nix {};
+
+  timescaledb = callPackage ../servers/sql/postgresql/ext/timescaledb.nix {};
+
+  tsearch_extras = callPackage ../servers/sql/postgresql/ext/tsearch_extras.nix { };
 
   pigz = callPackage ../tools/compression/pigz { };
 
@@ -11978,18 +11997,6 @@ in
 
   pdf2xml = callPackage ../development/libraries/pdf2xml {} ;
 
-  pg_repack = callPackage ../servers/sql/postgresql/pg_repack {};
-
-  pg_similarity = callPackage ../servers/sql/postgresql/pg_similarity {};
-
-  pgroonga = callPackage ../servers/sql/postgresql/pgroonga {};
-
-  plv8 = callPackage ../servers/sql/postgresql/plv8 {
-    v8 = callPackage ../development/libraries/v8/plv8_6_x.nix {
-      inherit (python2Packages) python;
-    };
-  };
-
   phonon = callPackage ../development/libraries/phonon {};
 
   phonon-backend-gstreamer = callPackage ../development/libraries/phonon/backends/gstreamer.nix {};
@@ -13931,7 +13938,7 @@ in
     postgresql_10
     postgresql_11;
 
-  postgresql_jdbc = callPackage ../servers/sql/postgresql/jdbc { };
+  postgresql_jdbc = callPackage ../development/java-modules/postgresql_jdbc { };
 
   inherit (callPackage ../servers/monitoring/prometheus {
     buildGoPackage = buildGo110Package;
@@ -13971,7 +13978,7 @@ in
   prometheus-varnish-exporter = callPackage ../servers/monitoring/prometheus/varnish-exporter.nix { };
   prometheus-jmx-httpserver = callPackage ../servers/monitoring/prometheus/jmx-httpserver.nix {  };
 
-  psqlodbc = callPackage ../servers/sql/postgresql/psqlodbc { };
+  psqlodbc = callPackage ../development/libraries/psqlodbc { };
 
   pure-ftpd = callPackage ../servers/ftp/pure-ftpd { };
 
@@ -19612,8 +19619,6 @@ in
     fftw = fftwSinglePrec;
   };
 
-  timescaledb = callPackage ../servers/sql/postgresql/timescaledb {};
-
   timewarrior = callPackage ../applications/misc/timewarrior { };
 
   timidity = callPackage ../tools/misc/timidity { };
@@ -19699,8 +19704,6 @@ in
 
   trojita = libsForQt5.callPackage ../applications/networking/mailreaders/trojita { };
 
-  tsearch_extras = callPackage ../servers/sql/postgresql/tsearch_extras { };
-
   tudu = callPackage ../applications/office/tudu { };
 
   tuxguitar = callPackage ../applications/editors/music/tuxguitar { };
