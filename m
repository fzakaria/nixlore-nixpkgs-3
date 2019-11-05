From: "Claudio Bley" <cbley@exa-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] ntopng: Use Lua 5.3 from nixpkgs
Date: Tue, 05 Nov 2019 22:08:10 +0000
Message-ID: <72862.patch.99b8cc475952@nixpkgs.nixlore.dev>
In-Reply-To: <72862@nixpkgs.nixlore.dev>
References: <72862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72862/commits/99b8cc4759521c34174d36e6d2a92c63d171838f
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of building liblua from the third-party folder, use the static
library from lua5_3 instead.
---
 .../ntopng/0003-skip-building-lua.patch       | 36 +++++++++++++++++++
 pkgs/tools/networking/ntopng/default.nix      | 12 ++++---
 2 files changed, 44 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/tools/networking/ntopng/0003-skip-building-lua.patch

diff --git a/pkgs/tools/networking/ntopng/0003-skip-building-lua.patch b/pkgs/tools/networking/ntopng/0003-skip-building-lua.patch
new file mode 100644
index 000000000000..053227b77697
--- /dev/null
+++ b/pkgs/tools/networking/ntopng/0003-skip-building-lua.patch
@@ -0,0 +1,36 @@
+diff --git a/Makefile.in b/Makefile.in
+index bd1ca568a..ec51ed58b 100755
+--- a/Makefile.in
++++ b/Makefile.in
+@@ -38,9 +38,8 @@ else ifeq ($(OS), $(filter $(OS), FreeBSD))
+ 	LUA_PLATFORM=freebsd
+ endif
+ 
+-LUA_HOME=${PWD}/third-party/lua-5.3.5
+-LUA_INC=-I$(LUA_HOME)/src -DDONT_USE_LUAJIT
+-LUA_LIB=$(LUA_HOME)/src/liblua.a
++LUA_INC=$(shell pkg-config --cflags lua) -DDONT_USE_LUAJIT
++LUA_LIB=$(shell pkg-config --variable=libdir lua)/liblua.a
+ 
+ ######
+ LIBRRDTOOL_HOME=${PWD}/third-party/rrdtool-1.4.8
+@@ -127,7 +126,7 @@ RPM_PKG = $(TARGET)-$(NTOPNG_VERSION)-@REVISION@.$(PLATFORM).rpm
+ RPM_DATA_PKG = $(TARGET)-data-$(NTOPNG_VERSION)-@REVISION@.noarch.rpm
+ ######
+ 
+-LIB_TARGETS = $(LUA_LIB)
++#LIB_TARGETS = $(LUA_LIB)
+ 
+ ifneq ($(HAS_ZEROMQ), 0)
+ LIB_TARGETS += $(ZEROMQ_LIB)
+@@ -161,8 +160,8 @@ HEADERS = $(wildcard include/*.h) @PRO_HEADERS@
+ $(TARGET): $(OBJECTS) $(LIB_TARGETS) Makefile
+ 	$(GPP) $(OBJECTS) -Wall $(NLIBS) -o $@
+ 
+-$(LUA_LIB):
+-	cd $(LUA_HOME); @GMAKE@ $(LUA_PLATFORM)
++#$(LUA_LIB):
++#	cd $(LUA_HOME); @GMAKE@ $(LUA_PLATFORM)
+ 
+ $(ZEROMQ_LIB):
+ 	cd $(ZEROMQ_HOME); ./configure --without-documentation --without-libsodium; @GMAKE@
diff --git a/pkgs/tools/networking/ntopng/default.nix b/pkgs/tools/networking/ntopng/default.nix
index 800929a5b75d..c36ba46e7dd5 100644
--- a/pkgs/tools/networking/ntopng/default.nix
+++ b/pkgs/tools/networking/ntopng/default.nix
@@ -1,10 +1,10 @@
 { stdenv, fetchFromGitHub, libpcap,/* gnutls, libgcrypt,*/ libxml2, glib
 , geoip, geolite-legacy, sqlite, which, autoreconfHook, mariadb, readline80
-, pkgconfig, groff, curl, json_c, zeromq, rrdtool, libmaxminddb
+, pkgconfig, groff, curl, json_c, lua5_3, zeromq, rrdtool, libmaxminddb
 }:
 
-# ntopng includes LuaJIT, mongoose, rrdtool and zeromq in its third-party/
-# directory, but we use zeromq, and rrdtool from nixpkgs
+# ntopng includes Lua, mongoose, rrdtool and zeromq in its third-party/
+# directory, but we use lua, zeromq, and rrdtool from nixpkgs
 
 let
   ndpi = fetchFromGitHub {
@@ -27,15 +27,19 @@ in stdenv.mkDerivation rec {
   postUnpack = ''
     cp    --recursive ${ndpi} $sourceRoot/nDPI
     chmod --recursive +w $sourceRoot/nDPI
+    # ensure that lua or rrdtool from third-party is not used accidentally
+    rm --recursive --force $sourceRoot/third-party/lua-5.*
+    rm --recursive --force $sourceRoot/third-party/rrdtool-*
   '';
 
   patches = [
     ./0001-Undo-weird-modification-of-data_dir.patch
     ./0002-fix-cookie-match-issue.patch
+    ./0003-skip-building-lua.patch
   ];
 
   buildInputs = [ libpcap/* gnutls libgcrypt*/ libxml2 libmaxminddb glib geoip geolite-legacy
-    sqlite curl json_c zeromq mariadb readline80 rrdtool ];
+    sqlite curl json_c lua5_3 zeromq mariadb readline80 rrdtool ];
 
   nativeBuildInputs = [ autoreconfHook groff pkgconfig which ];
 
