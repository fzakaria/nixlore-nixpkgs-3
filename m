From: "Anders Papitto" <anderspapitto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distcc: 3.1 -> 2016-02-16
Date: Tue, 15 Mar 2016 05:43:24 +0000
Message-ID: <13932.patch.ac85f1ab4b46@nixpkgs.nixlore.dev>
In-Reply-To: <13932@nixpkgs.nixlore.dev>
References: <13932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13932/commits/ac85f1ab4b4610e2637d9af595d7aebb71db9698
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.1 is from 2008
---
 .../misc/distcc/20-minute-io-timeout.patch    | 12 -----------
 .../development/tools/misc/distcc/default.nix | 21 ++++++++++++-------
 2 files changed, 13 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/distcc/20-minute-io-timeout.patch

diff --git a/pkgs/development/tools/misc/distcc/20-minute-io-timeout.patch b/pkgs/development/tools/misc/distcc/20-minute-io-timeout.patch
deleted file mode 100644
index 175060137fda..000000000000
--- a/pkgs/development/tools/misc/distcc/20-minute-io-timeout.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -ubr distcc-3.1-orig/src/io.c distcc-3.1-patched/src/io.c
---- distcc-3.1-orig/src/io.c	2008-12-02 22:50:25.000000000 +0100
-+++ distcc-3.1-patched/src/io.c	2010-01-07 15:07:18.000000000 +0100
-@@ -64,7 +64,7 @@
- 
- /** Timeout for all IO other than opening connections.  Much longer, because
-  * compiling files can take a long time. **/
--const int dcc_io_timeout = 300; /* seconds */
-+const int dcc_io_timeout = 1200; /* seconds */
- 
- 
- /**
diff --git a/pkgs/development/tools/misc/distcc/default.nix b/pkgs/development/tools/misc/distcc/default.nix
index 0b42b88ef7ac..cf9d7a019204 100644
--- a/pkgs/development/tools/misc/distcc/default.nix
+++ b/pkgs/development/tools/misc/distcc/default.nix
@@ -1,21 +1,25 @@
-{ stdenv, fetchurl, popt, avahi, pkgconfig, python, gtk, runCommand, gcc
+{ stdenv, fetchFromGitHub, popt, avahi, pkgconfig, python, gtk, runCommand, gcc, autoconf, automake, which, procps
 , sysconfDir ? ""   # set this parameter to override the default value $out/etc
 , static ? false
 }:
 
 let
   name    = "distcc";
-  version = "3.1";
+  version = "2016-02-24";
   distcc = stdenv.mkDerivation {
     name = "${name}-${version}";
-    src = fetchurl {
-      url = "http://distcc.googlecode.com/files/${name}-${version}.tar.bz2";
-      sha256 = "f55dbafd76bed3ce57e1bbcdab1329227808890d90f4c724fcd2d53f934ddd89";
+    src = fetchFromGitHub {
+      owner = "distcc";
+      repo = "distcc";
+      rev = "b2fa4e21b4029e13e2c33f7b03ca43346f2cecb8";
+      sha256 = "1vj31wcdas8wy52hy6749mlrca9v6ynycdiigx5ay8pnya9z73c6";
     };
 
-    buildInputs = [popt avahi pkgconfig python gtk];
+    buildInputs = [popt avahi pkgconfig python gtk autoconf automake pkgconfig which procps];
     preConfigure =
     ''
+      export CPATH=$(ls -d ${gcc.cc}/lib/gcc/*/${gcc.cc.version}/plugin/include)
+
       configureFlagsArray=( CFLAGS="-O2 -fno-strict-aliasing"
                             CXXFLAGS="-O2 -fno-strict-aliasing"
           --mandir=$out/share/man
@@ -29,8 +33,9 @@ let
                             --disable-Werror   # a must on gcc 4.6
                            )
       installFlags="sysconfdir=$out/etc";
+
+      ./autogen.sh
     '';
-    patches = [ ./20-minute-io-timeout.patch ];
 
     # The test suite fails because it uses hard-coded paths, i.e. /usr/bin/gcc.
     doCheck = false;
@@ -69,7 +74,7 @@ let
       license = "GPL";
 
       platforms = stdenv.lib.platforms.linux;
-      maintainers = [ stdenv.lib.maintainers.simons ];
+      maintainers = with stdenv.lib.maintainers; [ simons anderspapitto ];
     };
   };
 in
