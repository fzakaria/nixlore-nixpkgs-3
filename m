From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] z88dk : init at 20180217-49a7c60
Date: Fri, 16 Feb 2018 14:07:50 +0000
Message-ID: <35039.patch.0269b0035ef8@nixpkgs.nixlore.dev>
In-Reply-To: <35039@nixpkgs.nixlore.dev>
References: <35039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35039/commits/0269b0035ef819908ba166b50d4ccdb040966a28
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/z88dk/Makefile.patch            | 60 +++++++++++++++++++
 pkgs/development/compilers/z88dk/default.nix  | 46 ++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 108 insertions(+)
 create mode 100644 pkgs/development/compilers/z88dk/Makefile.patch
 create mode 100644 pkgs/development/compilers/z88dk/default.nix

diff --git a/pkgs/development/compilers/z88dk/Makefile.patch b/pkgs/development/compilers/z88dk/Makefile.patch
new file mode 100644
index 000000000000..538ea5607256
--- /dev/null
+++ b/pkgs/development/compilers/z88dk/Makefile.patch
@@ -0,0 +1,60 @@
+--- /nix/store/lqr8s3yi8gn98gf3xybrmxg2dj1d4li2-source/Makefile	1970-01-01 01:00:01.000000000 +0100
++++ lqr8s3yi8gn98gf3xybrmxg2dj1d4li2-source/Makefile	2018-02-16 13:28:44.979280387 +0100
+@@ -8,32 +8,32 @@
+ # ---> Configurable parameters are below his point
+ prefix ?= /usr/local
+ prefix_share = $(prefix)/share/z88dk
+-git_rev = $(shell git rev-parse --short HEAD)
+-git_count = $(shell git rev-list --count HEAD)
+-version := $(shell date +%Y%m%d)
++git_rev ?= $(shell git rev-parse --short HEAD)
++git_count ?= $(shell git rev-list --count HEAD)
++version ?= $(shell date +%Y%m%d)
+ 
+ INSTALL ?= install
+ CFLAGS ?= -O2
+ CC ?= gcc
+ # Prefix for executables (eg z88dk-, hence z88dk-z80asm, z88dk-copt etc)
+-EXEC_PREFIX ?= 
++EXEC_PREFIX ?=
+ CROSS ?= 0
+ 
+ # --> End of Configurable Options
+ 
+-export CC INSTALL CFLAGS EXEC_PREFIX CROSS 
++export CC INSTALL CFLAGS EXEC_PREFIX CROSS
+ 
+ all: setup appmake copt zcpp ucpp sccz80 z80asm zcc zpragma zx7 z80nm lstmanip ticks z80svg testsuite z88dk-lib
+ 
+ setup:
+ 	$(shell if [ "${git_count}" != "" ]; then \
+-	    echo '#define PREFIX "${prefix_share}"' > src/config.h; \
++	    echo '#define PREFIX "${DESTDIR}${prefix_share}"' > src/config.h; \
+ 	    echo '#define UNIX 1' >> src/config.h; \
+ 	    echo '#define EXEC_PREFIX "${EXEC_PREFIX}"' >> src/config.h; \
+ 	    echo '#define Z88DK_VERSION "${git_count}-${git_rev}-${version}"' >> src/config.h; \
+ 	fi)
+ 	$(shell if [ ! -f src/config.h ]; then \
+-	    echo '#define PREFIX "${prefix_share}"' > src/config.h; \
++	    echo '#define PREFIX "${DESTDIR}${prefix_share}"' > src/config.h; \
+ 	    echo '#define UNIX 1' >> src/config.h; \
+ 	    echo '#define EXEC_PREFIX "${EXEC_PREFIX}"' >> src/config.h; \
+ 	    echo '#define Z88DK_VERSION "unknown-unknown-${version}"' >> src/config.h; \
+@@ -103,7 +103,7 @@
+ 	cd libsrc ; $(MAKE) install
+ 
+ install: install-clean
+-	install -d $(DESTDIR)/$(prefix) $(DESTDIR)/$(prefix_share)/lib 
++	install -d $(DESTDIR)/$(prefix) $(DESTDIR)/$(prefix_share)/lib
+ 	$(MAKE) -C src/appmake PREFIX=$(DESTDIR)/$(prefix) install
+ 	$(MAKE) -C src/copt PREFIX=$(DESTDIR)/$(prefix) install
+ 	$(MAKE) -C src/ucpp PREFIX=$(DESTDIR)/$(prefix) install
+@@ -131,7 +131,7 @@
+ test:
+ 	$(MAKE) -C test
+ 
+-testsuite: 
++testsuite:
+ 	$(MAKE) -C testsuite
+ 
+ install-clean:
diff --git a/pkgs/development/compilers/z88dk/default.nix b/pkgs/development/compilers/z88dk/default.nix
new file mode 100644
index 000000000000..71975ff81173
--- /dev/null
+++ b/pkgs/development/compilers/z88dk/default.nix
@@ -0,0 +1,46 @@
+{ fetchFromGitHub, stdenv, makeWrapper, unzip, libxml2, m4, uthash }:
+
+stdenv.mkDerivation rec {
+
+  pname = "z88dk";
+  version = "20180217";
+  rev = "49a7c6032b2675af742f5b0b3aa5bd5260bdd814";
+  short_rev = "${builtins.substring 0 7 rev}";
+  name = "${pname}-${version}-${short_rev}";
+
+  src = fetchFromGitHub {
+    owner = "z88dk";
+    repo  = "${pname}";
+    rev = "${rev}";
+    sha256 = "0jd312jcl0rqn15c2nbllpqz2x67hwvkhlz2smbqjyv8mrbhqbcc";
+  };
+
+  meta = with stdenv.lib; {
+    homepage    = https://www.z88dk.org;
+    description = "z80 Development Kit";
+    license     = "Clarified-Artistic";
+    maintainers = [ maintainers.genesis ];
+    platforms = platforms.linux;
+  };
+
+  patches = [ ./Makefile.patch ];
+
+  postPatch =
+  ''
+    # we dont rely on build.sh :
+    make clean
+    export PATH="$PWD/bin:$PATH" # needed to have zcc in testsuite
+    export ZCCCFG=$PWD/lib/config/
+  '';
+
+  makeFlags = [ "DESTDIR=$(out)" "prefix=/" "git_rev=${short_rev}"
+                "version=${version}" "git_count=0"];
+  nativeBuildInputs = [ makeWrapper unzip ];
+  buildInputs = [ libxml2 m4 uthash ];
+
+  preInstall = ''
+    mkdir -p $out/{bin,share}
+  '';
+
+  installTargets = "libs install";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fbe12e462d02..0c662c6acec2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6714,6 +6714,8 @@ with pkgs;
 
   yosys = callPackage ../development/compilers/yosys { };
 
+  z88dk = callPackage ../development/compilers/z88dk { };
+
   zulu8 = callPackage ../development/compilers/zulu/8.nix { };
   zulu9 = callPackage ../development/compilers/zulu { };
   zulu = zulu9;
