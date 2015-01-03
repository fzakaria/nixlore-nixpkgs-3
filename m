From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add package 'radeontop'.
Date: Sat, 03 Jan 2015 20:24:07 +0000
Message-ID: <5560.patch.f9afb8e6cbf8@nixpkgs.nixlore.dev>
In-Reply-To: <5560@nixpkgs.nixlore.dev>
References: <5560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5560/commits/f9afb8e6cbf8deb9e6b46352d42ea3509a02074b
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/radeontop/default.nix  | 39 +++++++++++++++++++
 .../linux/radeontop/install-paths.patch       | 36 +++++++++++++++++
 .../linux/radeontop/version-header.patch      | 21 ++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 98 insertions(+)
 create mode 100644 pkgs/os-specific/linux/radeontop/default.nix
 create mode 100644 pkgs/os-specific/linux/radeontop/install-paths.patch
 create mode 100644 pkgs/os-specific/linux/radeontop/version-header.patch

diff --git a/pkgs/os-specific/linux/radeontop/default.nix b/pkgs/os-specific/linux/radeontop/default.nix
new file mode 100644
index 000000000000..ed159bbf37f9
--- /dev/null
+++ b/pkgs/os-specific/linux/radeontop/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchurl, substituteAll, pkgconfig
+, gettext, ncurses, libdrm, libpciaccess }:
+
+stdenv.mkDerivation rec {
+  name = "radeontop-${version}";
+  version = "0.8";
+
+  src = fetchurl {
+    url = "https://github.com/clbr/radeontop/archive/v${version}.tar.gz";
+    sha256 = "12c4kpr9zy2a21k8mck9cbfwm54x1l0i96va97m70pc9ramf2c24";
+  };
+
+  buildInputs = [ pkgconfig gettext ncurses libdrm libpciaccess ];
+
+  patches = [
+    ./install-paths.patch
+
+    # The default generation of version.h expects a git clone.
+    (substituteAll {
+      src = ./version-header.patch;
+      inherit version;
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace radeontop.c \
+      --replace /usr/share/locale $out/share/locale
+  '';
+
+  makeFlags = "DESTDIR=$(out)";
+
+  meta = with stdenv.lib; {
+    description = "Top-like tool for viewing AMD Radeon GPU utilization";
+    homepage = https://github.com/clbr/radeontop;
+    platforms = platforms.linux;
+    license = licenses.gpl3;
+    maintainers = [ maintainers.rycee ];
+  };
+}
diff --git a/pkgs/os-specific/linux/radeontop/install-paths.patch b/pkgs/os-specific/linux/radeontop/install-paths.patch
new file mode 100644
index 000000000000..59aee99d0bc3
--- /dev/null
+++ b/pkgs/os-specific/linux/radeontop/install-paths.patch
@@ -0,0 +1,36 @@
+diff -Nurp radeontop-0.8-orig/Makefile radeontop-0.8/Makefile
+--- radeontop-0.8-orig/Makefile	2015-01-03 09:34:30.205507608 +0100
++++ radeontop-0.8/Makefile	2015-01-03 09:43:22.835174006 +0100
+@@ -7,7 +7,6 @@
+ #	nostrip	disable stripping, default off
+ #	plain	apply neither -g nor -s.
+ 
+-PREFIX ?= /usr
+ INSTALL ?= install
+ 
+ nls ?= 1
+@@ -74,10 +73,10 @@ trans:
+ 	--package-name radeontop
+ 
+ install: all
+-	$(INSTALL) -D -m755 $(bin) $(DESTDIR)/$(PREFIX)/sbin/$(bin)
+-	$(INSTALL) -D -m644 radeontop.1 $(DESTDIR)/$(PREFIX)/share/man/man1/radeontop.1
++	$(INSTALL) -D -m755 $(bin) $(DESTDIR)/sbin/$(bin)
++	$(INSTALL) -D -m644 radeontop.1 $(DESTDIR)/share/man/man1/radeontop.1
+ ifeq ($(nls), 1)
+-	$(MAKE) -C translations install PREFIX=$(PREFIX)
++	$(MAKE) -C translations install DESTDIR=$(DESTDIR)
+ endif
+ 
+ man:
+diff -Nurp radeontop-0.8-orig/translations/Makefile radeontop-0.8/translations/Makefile
+--- radeontop-0.8-orig/translations/Makefile	2015-01-03 09:34:30.205507608 +0100
++++ radeontop-0.8/translations/Makefile	2015-01-03 09:43:40.235309691 +0100
+@@ -15,6 +15,6 @@ $(obj): $(src)
+ 	$(MSGFMT) -o $@ $<
+ 
+ %.inst: %.mo
+-	$(INSTALL) -D -m 644 $< $(DESTDIR)/$(PREFIX)/share/locale/$*/LC_MESSAGES/radeontop.mo
++	$(INSTALL) -D -m 644 $< $(DESTDIR)/share/locale/$*/LC_MESSAGES/radeontop.mo
+ 
+ install: all $(inst)
diff --git a/pkgs/os-specific/linux/radeontop/version-header.patch b/pkgs/os-specific/linux/radeontop/version-header.patch
new file mode 100644
index 000000000000..784464794d72
--- /dev/null
+++ b/pkgs/os-specific/linux/radeontop/version-header.patch
@@ -0,0 +1,21 @@
+diff -Nurp radeontop-0.8-orig/include/version.h radeontop-0.8/include/version.h
+--- radeontop-0.8-orig/include/version.h	1970-01-01 01:00:00.000000000 +0100
++++ radeontop-0.8/include/version.h	2015-01-03 09:34:58.114335049 +0100
+@@ -0,0 +1,6 @@
++#ifndef VER_H
++#define VER_H
++
++#define VERSION "@version@"
++
++#endif
+diff -Nurp radeontop-0.8-orig/Makefile radeontop-0.8/Makefile
+--- radeontop-0.8-orig/Makefile	2015-01-03 09:34:30.205507608 +0100
++++ radeontop-0.8/Makefile	2015-01-03 09:38:36.765881422 +0100
+@@ -67,7 +67,6 @@ clean:
+ .git:
+ 
+ $(verh): .git
+-	./getver.sh
+ 
+ trans:
+ 	xgettext -o translations/radeontop.pot -k_ *.c \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2e87913768a..e3e3c1569f86 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8604,6 +8604,8 @@ let
 
   radeontools = callPackage ../os-specific/linux/radeontools { };
 
+  radeontop = callPackage ../os-specific/linux/radeontop { };
+
   raspberrypifw = callPackage ../os-specific/linux/firmware/raspberrypi {};
 
   regionset = callPackage ../os-specific/linux/regionset { };
