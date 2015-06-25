From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mariadb: Use a multiple-output compatible style and fix MYSQL_DEFAULT_HOME
Date: Thu, 25 Jun 2015 01:03:18 +0000
Message-ID: <8494.patch.bdfe653b3a73@nixpkgs.nixlore.dev>
In-Reply-To: <8494@nixpkgs.nixlore.dev>
References: <8494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8494/commits/bdfe653b3a73bd42b0da93f4ec27f4f37f13f6ad
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/default.nix | 205 ++++++++++++++++++++-------
 pkgs/top-level/all-packages.nix      |   2 +-
 2 files changed, 151 insertions(+), 56 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 7ca962b6f47a..93be9249ee91 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -1,5 +1,6 @@
-{ stdenv, fetchurl, cmake, ncurses, zlib, openssl, pcre, boost, judy, bison, libxml2
-, libaio, libevent, groff, jemalloc, perl, fixDarwinDylibNames
+{ stdenv, fetchurl, cmake, ncurses, zlib, bzip2, lzma, lzo, lz4, openssl, pcre
+, boost, judy, bison, libxml2, libaio, libevent, groff, jemalloc, perl, readline
+, libgroonga, groonga-normalizer-mysql, fixDarwinDylibNames, pkgconfig
 }:
 
 with stdenv.lib;
@@ -12,35 +13,61 @@ stdenv.mkDerivation rec {
     sha256 = "0cm1j4805ypbmrhajn4ar5rqsis1p5haxs7c04b6k540gmfmxgrg";
   };
 
-  buildInputs = [ cmake ncurses openssl zlib pcre libxml2 boost judy bison libevent ]
-    ++ stdenv.lib.optionals stdenv.isLinux [ jemalloc libaio ]
+  nativeBuildInputs = [ pkgconfig bison cmake ]
     ++ stdenv.lib.optionals stdenv.isDarwin [ perl fixDarwinDylibNames ];
+  buildInputs = [
+    ncurses openssl zlib bzip2 lzma lzo lz4 pcre libxml2 boost judy libevent
+    readline libgroonga groonga-normalizer-mysql
+  ] ++ stdenv.lib.optionals stdenv.isLinux [ jemalloc libaio ];
 
   patches = stdenv.lib.optional stdenv.isDarwin ./my_context_asm.patch;
 
+  preConfigure = ''
+    # Install Paths
+    cmakeFlagsArray+=("-DINSTALL_BINDIR=$bin/bin")
+    cmakeFlagsArray+=("-DINSTALL_SBINDIR=$bin/sbin")
+    cmakeFlagsArray+=("-DINSTALL_SCRIPTDIR=$bin/bin")
+    cmakeFlagsArray+=("-DINSTALL_SYSCONFDIR=/etc")
+    cmakeFlagsArray+=("-DINSTALL_SYSCONF2DIR=/etc/my.cnf.d")
+
+    cmakeFlagsArray+=("-DINSTALL_LIBDIR=$lib/lib")
+    cmakeFlagsArray+=("-DINSTALL_PLUGINDIR=$lib/lib/mysql/plugin")
+
+    cmakeFlagsArray+=("-DINSTALL_INCLUDEDIR=$dev/include/mysql")
+
+    cmakeFlagsArray+=("-DINSTALL_DOCDIR=$doc/share/doc")
+    cmakeFlagsArray+=("-DINSTALL_DOCREADMEDIR=$doc/share/doc")
+    cmakeFlagsArray+=("-DINSTALL_MANDIR=$man/share/man")
+    cmakeFlagsArray+=("-DINSTALL_INFODIR=$doc/share/info")
+
+    cmakeFlagsArray+=("-DINSTALL_SHAREDIR=$data/share")
+    cmakeFlagsArray+=("-DINSTALL_MYSQLSHAREDIR=$data/share/mysql")
+    cmakeFlagsArray+=("-DINSTALL_SUPPORTFILESDIR=$data/share/mysql")
+    cmakeFlagsArray+=("-DINSTALL_MYSQLTESTDIR=$TMPDIR")
+    cmakeFlagsArray+=("-DINSTALL_SQLBENCHDIR=$TMPDIR")
+  '';
+
   cmakeFlags = [
+    # Don't use an install prefix because this breaks the install
+    # since mariadb then treats all other paths as relative
+    "-DCMAKE_INSTALL_PREFIX=/"
+
+    # Other Path Options
+    "-DMYSQL_DATADIR=/var/lib/mysql"
+    "-DMYSQL_UNIX_ADDR=/run/mysqld/mysqld.sock"
+
+    # General Build Options
     "-DBUILD_CONFIG=mysql_release"
+    "-DWITH_UNIT_TESTS=OFF"
     "-DDEFAULT_CHARSET=utf8"
     "-DDEFAULT_COLLATION=utf8_general_ci"
     "-DENABLED_LOCAL_INFILE=ON"
-    "-DMYSQL_UNIX_ADDR=/run/mysqld/mysqld.sock"
-    "-DMYSQL_DATADIR=/var/lib/mysql"
-    "-DINSTALL_SYSCONFDIR=etc/mysql"
-    "-DINSTALL_INFODIR=share/mysql/docs"
-    "-DINSTALL_MANDIR=share/man"
-    "-DINSTALL_PLUGINDIR=lib/mysql/plugin"
-    "-DINSTALL_SCRIPTDIR=bin"
-    "-DINSTALL_INCLUDEDIR=include/mysql"
-    "-DINSTALL_DOCREADMEDIR=share/mysql"
-    "-DINSTALL_SUPPORTFILESDIR=share/mysql"
-    "-DINSTALL_MYSQLSHAREDIR=share/mysql"
-    "-DINSTALL_DOCDIR=share/mysql/docs"
-    "-DINSTALL_SHAREDIR=share/mysql"
+
+    # Features
     "-DWITH_READLINE=ON"
     "-DWITH_ZLIB=system"
     "-DWITH_SSL=system"
     "-DWITH_PCRE=system"
-    "-DWITH_EMBEDDED_SERVER=yes"
     "-DWITH_EXTRA_CHARSETS=complex"
     "-DWITH_EMBEDDED_SERVER=ON"
     "-DWITH_ARCHIVE_STORAGE_ENGINE=1"
@@ -55,54 +82,122 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  outputs = [ "out" "lib" ];
+  outputs = [ "out" "bin" "dev" "lib" "data" "man" "doc" ];
 
   prePatch = ''
     substituteInPlace cmake/libutils.cmake \
       --replace /usr/bin/libtool libtool
-    sed -i "s,SET(DEFAULT_MYSQL_HOME.*$,SET(DEFAULT_MYSQL_HOME /not/a/real/dir),g" CMakeLists.txt
-    sed -i "s,SET(PLUGINDIR.*$,SET(PLUGINDIR $lib/lib/mysql/plugin),g" CMakeLists.txt
-
-    sed -i "s,SET(pkgincludedir.*$,SET(pkgincludedir $lib/include),g" scripts/CMakeLists.txt
-    sed -i "s,SET(pkglibdir.*$,SET(pkglibdir $lib/lib),g" scripts/CMakeLists.txt
-    sed -i "s,SET(pkgplugindir.*$,SET(pkgplugindir $lib/lib/mysql/plugin),g" scripts/CMakeLists.txt
-
-    sed -i "s,set(libdir.*$,SET(libdir $lib/lib),g" storage/mroonga/vendor/groonga/CMakeLists.txt
-    sed -i "s,set(includedir.*$,SET(includedir $lib/include),g" storage/mroonga/vendor/groonga/CMakeLists.txt
-    sed -i "/\"\$[{]CMAKE_INSTALL_PREFIX}\/\$[{]GRN_RELATIVE_PLUGINS_DIR}\"/d" storage/mroonga/vendor/groonga/CMakeLists.txt
-    sed -i "s,set(GRN_PLUGINS_DIR.*$,SET(GRN_PLUGINS_DIR $lib/\$\{GRN_RELATIVE_PLUGINS_DIR}),g" storage/mroonga/vendor/groonga/CMakeLists.txt
-    sed -i 's,[^"]*/var/log,/var/log,g' storage/mroonga/vendor/groonga/CMakeLists.txt
+
+    # We are providing our own version of groonga so don't build the bundled version
+    rm -r storage/mroonga/vendor
+
+    # We need to override these SET calls because they hardcode paths within DEFAULT_MYSQL_HOME
+    sed -i "s,SET(DEFAULT_MYSQL_HOME.*$,SET(DEFAULT_MYSQL_HOME \"$data\"),g" CMakeLists.txt
+    sed -i "s,SET(SHAREDIR.*$,SET(SHAREDIR \"\''${INSTALL_MYSQLSHAREDIR}\"),g" CMakeLists.txt
+    sed -i "s,SET(PLUGINDIR.*$,SET(PLUGINDIR \"\''${INSTALL_PLUGINDIR}\"),g" CMakeLists.txt
+
+    # Don't install data files, this breaks the build as it tries to install in /data
+    sed -i '/INSTALL.*DESTINATION data/d' sql/CMakeLists.txt
+
+    # Install all of the etc files to $doc/etc instead of /etc
+    sed -e "s,\''${INSTALL_SYSCONF,$doc/\0,g" \
+      -i support-files/CMakeLists.txt \
+      -i storage/tokudb/CMakeLists.txt
+  '';
+
+  preInstall = ''
+    # Create output directories that mariadb doesn't
+    mkdir -p $bin/{bin,sbin}
   '';
 
   postInstall = ''
-    substituteInPlace $out/bin/mysql_install_db \
-      --replace basedir=\"\" basedir=\"$out\"
+    substituteInPlace $bin/bin/mysql_install_db \
+      --replace basedir=\"\" basedir=\"$bin\"
 
     # Remove superfluous files
-    rm -r $out/mysql-test $out/sql-bench $out/data # Don't need testing data
-    rm $out/share/man/man1/mysql-test-run.pl.1
-    rm $out/bin/rcmysql # Not needed with nixos units
-    rm $out/bin/mysqlbug # Encodes a path to gcc and not really useful
-    find $out/bin -name \*test\* -exec rm {} \;
-
-    # Separate libs and includes into their own derivation
-    mkdir -p $lib
-    mv $out/lib $lib
-    mv $out/include $lib
-
-    # Fix the mysql_config
-    sed -i $out/bin/mysql_config \
-      -e 's,-lz,-L${zlib}/lib -lz,g' \
-      -e 's,-lssl,-L${openssl}/lib -lssl,g'
+    rm $bin/sbin/rcmysql # Not needed with nixos units
+    rm $bin/bin/mysqlbug # Encodes a path to gcc and not really useful
+    rm -r $doc/etc/{logrotate,init}.d
+
+    # Move some helper scripts into bin
+    mv $data/share/mysql/mysql{-log-rotate,.server} $bin/bin
+    rm $data/share/mysql/{binary-configure,mysqld_multi.server}
+
+    # Add mysql_config to dev since configure scripts use it
+    mkdir -p $dev/bin
+    mv $bin/bin/mysql_config $dev/bin
+    sed -i "/\(execdir\|bindir\)/ s,'[^\"']*',$dev/bin,g" $dev/bin/mysql_config
+
+    # Make dev propagate libs so that linking works
+    mkdir -p $dev/nix-support
+    echo "$lib" >> $dev/nix-support/propagated-native-build-inputs
+
+    # We expect to be storing nothing in out
+    # rmdir should therefore succeed
+    if ! rmdir $out; then
+      echo "$out unexpected contained files"
+      exit 1
+    fi
+
+    # Out needs to propagate the expected installed files
+    mkdir -p $out/nix-support
+    echo "$bin" >> $out/nix-support/propagated-native-build-inputs
+    echo "$man" >> $out/nix-support/propagated-native-build-inputs
+  '';
 
-    # Add mysql_config to libs since configure scripts use it
-    mkdir -p $lib/bin
-    cp $out/bin/mysql_config $lib/bin
-    sed -i "/\(execdir\|bindir\)/ s,'[^\"']*',$lib/bin,g" $lib/bin/mysql_config
+  preFixup = ''
+    # Fix the mysql_config link time library options
+    sed \
+      -e 's,-lz,-L${zlib}/lib -lz,g' \
+      -e 's,-lssl,-L${openssl}/lib -lssl,g' \
+      -i $dev/bin/mysql_config
+  '';
 
-    # Make sure to propagate lib for compatability
-    mkdir -p $out/nix-support
-    echo "$lib" > $out/nix-support/propagated-native-build-inputs
+  postFixup = ''
+    # Make sure there are no extraneous references
+    check_references () {
+      if grep -qr "$1" "$2"; then
+        echo "Extraneous $1 in $2" >&2
+        exit 1
+      fi
+    }
+
+    check_references "$dev" "$out"
+    check_references "$doc" "$out"
+
+    check_references "$out" "$bin"
+    check_references "$dev" "$bin"
+    check_references "$man" "$bin"
+    check_references "$doc" "$bin"
+
+    check_references "$out" "$dev"
+    check_references "$bin" "$dev"
+    check_references "$man" "$dev"
+    check_references "$doc" "$dev"
+
+    check_references "$out" "$lib"
+    check_references "$bin" "$lib"
+    check_references "$dev" "$lib"
+    check_references "$man" "$lib"
+    check_references "$doc" "$lib"
+
+    check_references "$out" "$data"
+    check_references "$bin" "$data"
+    check_references "$dev" "$data"
+    check_references "$lib" "$data"
+    check_references "$man" "$data"
+    check_references "$doc" "$data"
+
+    check_references "$out" "$man"
+    check_references "$bin" "$man"
+    check_references "$dev" "$man"
+    check_references "$lib" "$man"
+    check_references "$data" "$man"
+    check_references "$doc" "$man"
+
+    check_references "$out" "$doc"
+    check_references "$dev" "$doc"
+    check_references "$man" "$doc"
   '';
 
   passthru.mysqlVersion = "5.6";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ede147d5446..70ab84530bd4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9041,7 +9041,7 @@ let
   mysql55 = callPackage ../servers/sql/mysql/5.5.x.nix { };
 
   mysql = mariadb;
-  libmysql = mysql.lib;
+  libmysql = mysql.dev;
 
   mysql_jdbc = callPackage ../servers/sql/mysql/jdbc { };
 
