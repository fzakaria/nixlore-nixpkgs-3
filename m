From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] tqt (tde): init on R14.0.3
Date: Sun, 18 Sep 2016 02:15:30 +0000
Message-ID: <18715.patch.18546dc52a97@nixpkgs.nixlore.dev>
In-Reply-To: <18715@nixpkgs.nixlore.dev>
References: <18715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18715/commits/18546dc52a97859d6e7513cd1a43fd6b4e0948b2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TQT is a fork of QT3 library, rebranded for TDE.
---
 pkgs/desktops/tde/R14/default.nix             |  11 ++
 .../tqt3/0001-tqt-configure-pwd.diff          |  15 ++
 .../tqt3/0002-tqt-xrandr-test.diff            |  36 +++++
 .../tde/R14/dependencies/tqt3/default.nix     | 153 ++++++++++++++++++
 .../tde/R14/dependencies/tqt3/setup-hook.sh   |   3 +
 pkgs/top-level/all-packages.nix               |   4 +
 6 files changed, 222 insertions(+)
 create mode 100644 pkgs/desktops/tde/R14/default.nix
 create mode 100644 pkgs/desktops/tde/R14/dependencies/tqt3/0001-tqt-configure-pwd.diff
 create mode 100644 pkgs/desktops/tde/R14/dependencies/tqt3/0002-tqt-xrandr-test.diff
 create mode 100644 pkgs/desktops/tde/R14/dependencies/tqt3/default.nix
 create mode 100644 pkgs/desktops/tde/R14/dependencies/tqt3/setup-hook.sh

diff --git a/pkgs/desktops/tde/R14/default.nix b/pkgs/desktops/tde/R14/default.nix
new file mode 100644
index 000000000000..a1c79e914740
--- /dev/null
+++ b/pkgs/desktops/tde/R14/default.nix
@@ -0,0 +1,11 @@
+{ callPackage, pkgs }:
+
+rec {
+
+  #### Dependencies
+
+  tqt3-thread = callPackage ./dependencies/tqt3 { threadSupport = true; };
+  tqt3-nothread = callPackage ./dependencies/tqt3 { threadSupport = false; };
+  tqt3 = tqt3-thread;
+
+}
diff --git a/pkgs/desktops/tde/R14/dependencies/tqt3/0001-tqt-configure-pwd.diff b/pkgs/desktops/tde/R14/dependencies/tqt3/0001-tqt-configure-pwd.diff
new file mode 100644
index 000000000000..e6b0b9e12d23
--- /dev/null
+++ b/pkgs/desktops/tde/R14/dependencies/tqt3/0001-tqt-configure-pwd.diff
@@ -0,0 +1,15 @@
+diff -Naur dependencies-old/tqt3/configure dependencies/tqt3/configure
+--- dependencies-old/tqt3/configure	2015-01-08 10:50:12.000000000 -0200
++++ dependencies/tqt3/configure	2015-01-08 10:55:15.000000000 -0200
+@@ -15,9 +15,9 @@
+ relconf=`basename $0`
+ # the directory of this script is the "source tree"
+ relpath=`dirname $0`
+-relpath=`(cd $relpath; /bin/pwd)`
++relpath=`(cd $relpath; pwd)`
+ # the current directory is the "build tree" or "object tree"
+-outpath=`/bin/pwd`
++outpath=`pwd`
+ 
+ # later cache the command line in config.status
+ OPT_CMDLINE=`echo $@ | sed "s,-v ,,g; s,-v$,,g"`
diff --git a/pkgs/desktops/tde/R14/dependencies/tqt3/0002-tqt-xrandr-test.diff b/pkgs/desktops/tde/R14/dependencies/tqt3/0002-tqt-xrandr-test.diff
new file mode 100644
index 000000000000..336a15e7b6aa
--- /dev/null
+++ b/pkgs/desktops/tde/R14/dependencies/tqt3/0002-tqt-xrandr-test.diff
@@ -0,0 +1,36 @@
+diff -Naur dependencies-old/tqt3/config.tests/x11/xrandr.test dependencies/tqt3/config.tests/x11/xrandr.test
+--- dependencies-old/tqt3/config.tests/x11/xrandr.test	2014-12-06 23:01:44.000000000 -0200
++++ dependencies/tqt3/config.tests/x11/xrandr.test	2015-01-08 17:17:50.000000000 -0200
+@@ -52,10 +52,9 @@
+     INCDIRS="$IN_INCDIRS $XDIRS /usr/include /include"
+     F=
+     for INCDIR in $INCDIRS; do
+-	if [ -f $INCDIR/$INC -a -f $INCDIR/$INC2 ]; then
++	if [ -f $INCDIR/$INC ]; then
+ 	    F=yes
+ 	    XRANDR_H=$INCDIR/$INC
+-	    RANDR_H=$INCDIR/$INC2
+ 	    [ "$VERBOSE" = "yes" ] && echo "  Found $INC in $INCDIR"
+ 	    break
+ 	fi
+@@ -65,6 +64,20 @@
+ 	XRANDR=no
+ 	[ "$VERBOSE" = "yes" ] && echo "  Could not find $INC anywhere in $INCDIRS"
+     fi
++    F=
++    for INCDIR in $INCDIRS; do
++	if [ -f $INCDIR/$INC2 ]; then
++	    F=yes
++	    RANDR_H=$INCDIR/$INC2
++	    [ "$VERBOSE" = "yes" ] && echo "  Found $INC2 in $INCDIR"
++	    break
++	fi
++    done
++    if [ -z "$F" ]
++    then
++	XRANDR=no
++	[ "$VERBOSE" = "yes" ] && echo "  Could not find $INC2 anywhere in $INCDIRS"
++    fi
+ fi
+ 
+ # verify that we are using XRandR 1.x >= 1.1
diff --git a/pkgs/desktops/tde/R14/dependencies/tqt3/default.nix b/pkgs/desktops/tde/R14/dependencies/tqt3/default.nix
new file mode 100644
index 000000000000..1a9b6d6dcc0c
--- /dev/null
+++ b/pkgs/desktops/tde/R14/dependencies/tqt3/default.nix
@@ -0,0 +1,153 @@
+{ stdenv, fetchurl, pkgconfig, coreutils
+, libjpeg, libpng, libmng, zlib, libuuid, which
+, x11, xextproto, libX11, xlibsWrapper
+, threadSupport ? true
+, cupsSupport ? true, cups ? null
+, sqliteSupport ? true, sqlite ? null
+, mysqlSupport ? true, mysql ? null
+, postgresqlSupport ? true, postgresql ? null
+, odbcSupport ? true, unixODBC ? null
+, openglSupport ? true , mesa ? null, libXmu ? null
+, xftSupport ? true, libXft ? null
+, xrenderSupport ? true , libXrender ? null
+, xrandrSupport ? true, libXrandr ? null, randrproto ? null
+, xcursorSupport ? true, libXcursor ? null
+, xineramaSupport ? true, libXinerama ? null
+, xextSupport ? true, libXext ? null
+, smSupport ? true, libSM ? null
+}:
+
+assert cupsSupport -> cups != null;
+assert sqliteSupport -> sqlite != null;
+assert mysqlSupport -> mysql != null;
+assert postgresqlSupport -> postgresql != null;
+assert odbcSupport -> unixODBC != null;
+assert openglSupport -> mesa != null && libXmu != null;
+
+assert xftSupport -> libXft != null;
+assert xrenderSupport -> xftSupport && libXrender != null;
+assert xrandrSupport -> libXrandr != null && randrproto != null;
+assert xcursorSupport -> libXcursor != null;
+assert xineramaSupport -> libXinerama != null;
+assert xextSupport -> libXext != null;
+assert smSupport -> libSM != null;
+
+stdenv.mkDerivation rec {
+
+  name = "tqt3-"+ (toString(if threadSupport then "thread" else "nothread"))+ "-${version}";
+  version = "${majorVer}.${minorVer}";
+  majorVer = "R14";
+  minorVer = "0.3";
+  srcName = "tqt3-${version}";
+
+  src = fetchurl {
+    url = "mirror://tde/${version}/dependencies/${srcName}.tar.bz2";
+    sha256 = "04sm6752cmhc0jq9lcl9rv3d282mc8nqkda063160gn6jklby51x";
+  };
+
+  buildInputs = [ pkgconfig which libuuid coreutils ];
+  propagatedBuildInputs = [ libpng libmng libjpeg zlib x11
+    xlibsWrapper libX11 xextproto libXft libXrender ];
+
+  patches = [
+    # Resetting /bin/pwd to pwd
+    ./0001-tqt-configure-pwd.diff
+    # randr.h and xrandr.h aren't in the same place,
+    # so they need to be searched independently
+    ./0002-tqt-xrandr-test.diff ];
+
+  # tqt3 configure script doesn't use double-dash convention  
+  dontAddPrefix = true;
+  setupHook = ./setup-hook.sh;
+  configureFlags = ''
+    -v
+    -qt-gif
+    -system-zlib -system-libpng -system-libjpeg -system-libmng
+    -I${xextproto.out}/include
+    -L${libX11.out}/lib -I${libX11.dev}/include -lX11
+    ${if threadSupport then "-thread" else "-no-thread"}
+    ${if openglSupport
+      then "-dlopen-opengl
+       -L${mesa}/lib -I${mesa}/include
+       -L${libXmu.out}/lib -I${libXmu.dev}/include"
+      else ""}
+    ${if xrenderSupport
+      then "-xrender -L${libXrender.out}/lib -I${libXrender.dev}/include"
+      else "-no-xrender"}
+    ${if xrandrSupport
+      then "-xrandr -L${libXrandr.out}/lib -I${libXrandr.dev}/include
+      -I${randrproto}/include"
+      else "-no-xrandr"}
+    ${if xineramaSupport
+      then "-xinerama -L${libXinerama.out}/lib -I${libXinerama.dev}/include"
+      else "-no-xinerama"}
+    ${if xcursorSupport
+      then "-L${libXcursor.out}/lib -I${libXcursor.dev}/include"
+      else ""}
+    ${if xftSupport
+      then "-xft -L${libXft.out}/lib -I${libXft.dev}/include
+      -L${libXft.freetype.out}/lib -I${libXft.freetype.dev}/include
+      -L${libXft.fontconfig.lib}/lib -I${libXft.fontconfig.dev}/include"
+      else "-no-xft"}
+    ${if xextSupport
+      then "-L${libXext.out}/lib -I${libXext.dev}/include"
+      else ""}
+    ${if smSupport
+      then "-L${libSM.out}/lib -I${libSM.dev}/include"
+      else ""}
+    ${if cupsSupport
+      then "-L${cups.out}/lib -I${cups.dev}/include"
+      else ""}
+    ${if mysqlSupport
+      then "-qt-sql-mysql -L${mysql.lib}/lib
+      -I${mysql.lib}/include/mysql"
+      else ""}
+    ${if postgresqlSupport
+    then "-qt-sql-psql -L${postgresql.lib}/lib
+    -I${postgresql.out}/include -I${postgresql.out}/include/server"
+    else ""}
+    ${if sqliteSupport then "-qt-sql-sqlite
+      -L${sqlite.out}/lib/sqlite -I${sqlite.dev}/include" else ""}
+    ${if odbcSupport
+      then "-qt-sql-odbc -L${unixODBC}/lib -I${unixODBC}/include"
+      else ""}
+  '';
+
+  preConfigure = ''
+    for i in tqt3/config.tests/unix/checkavail \
+             tqt3/config.tests/*/*.test \
+             tqt3/mkspecs/*/qmake.conf; do
+      echo "Preprocessing $i..."
+      substituteInPlace "$i" \
+        --replace " /lib" " /FAILURE" \
+        --replace "/usr" "/FAILURE"
+    done
+  '';
+
+  configurePhase = ''
+    cd tqt3
+    sh configure -prefix $out $configureFlags
+    export LD_LIBRARY_PATH=$(pwd)/lib
+  '';
+
+  # Some scripts for other libraries doesn't recognize
+  # tqt-mt.pc; symlinking to tqt.pc is fine, however
+  postInstall = ''
+    cd $out/lib/pkgconfig
+    if test -f tqt-mt.pc; then
+      ln -s tqt-mt.pc tqt.pc
+    fi
+    '';
+
+  meta = with stdenv.lib;{
+    homepage = http://www.trinitydesktop.org;
+    description = "A fork of Qt3 library, tailored for TDE";
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.AndersonTorres ];
+    platforms = platforms.linux;
+  };
+
+  passthru = { inherit mysqlSupport; };
+}
+# Heavily based on QT-3 expression
+# TODO: multiple inputs
diff --git a/pkgs/desktops/tde/R14/dependencies/tqt3/setup-hook.sh b/pkgs/desktops/tde/R14/dependencies/tqt3/setup-hook.sh
new file mode 100644
index 000000000000..c06e4b93124a
--- /dev/null
+++ b/pkgs/desktops/tde/R14/dependencies/tqt3/setup-hook.sh
@@ -0,0 +1,3 @@
+
+export QTDIR=@out@
+export TQTDIR=@out@
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1fb20dab34d7..6c0945aef2b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17051,6 +17051,10 @@ with pkgs;
     pantheon-terminal = callPackage ../desktops/pantheon/apps/pantheon-terminal { };
   };
 
+  tde = recurseIntoAttrs (callPackage ../desktops/tde/R14 {
+    callPackage = pkgs.newScope pkgs.tde;
+  });
+
   redshift = callPackage ../applications/misc/redshift {
     inherit (python3Packages) python pygobject3 pyxdg;
   };
