From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/40] Make libfaketime deterministic.
Date: Tue, 15 Apr 2014 14:02:20 +0000
Message-ID: <2281.patch.cb8bd05a0172@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/cb8bd05a0172db9c02ba0067b21bbc0ce17cc522
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, do not link with rt to avoid duplicate definition error.

This was apparently something others have seen as well:
https://github.com/wolfcw/libfaketime/blob/master/packaging/Linux/Debian/avoid-spurious-lrt.patch
---
 .../libraries/libfaketime/avoid-spurious-lrt.patch   | 12 ++++++++++++
 pkgs/development/libraries/libfaketime/default.nix   |  7 ++++++-
 .../libfaketime/no-date-in-gzip-man-page.patch       | 12 ++++++++++++
 3 files changed, 30 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/libfaketime/avoid-spurious-lrt.patch
 create mode 100644 pkgs/development/libraries/libfaketime/no-date-in-gzip-man-page.patch

diff --git a/pkgs/development/libraries/libfaketime/avoid-spurious-lrt.patch b/pkgs/development/libraries/libfaketime/avoid-spurious-lrt.patch
new file mode 100644
index 000000000000..90eb88f3655f
--- /dev/null
+++ b/pkgs/development/libraries/libfaketime/avoid-spurious-lrt.patch
@@ -0,0 +1,12 @@
+diff -ur libfaketime-0.9.5.orig/src/Makefile libfaketime-0.9.5/src/Makefile
+--- libfaketime-0.9.5.orig/src/Makefile	2013-10-13 11:19:30.000000000 +0200
++++ libfaketime-0.9.5/src/Makefile	2014-04-11 21:58:06.285435083 +0200
+@@ -69,7 +69,7 @@
+ 
+ CFLAGS += -std=gnu99 -Wall -Wextra -Werror -DFAKE_STAT -DFAKE_SLEEP -DFAKE_TIMERS -DFAKE_INTERNAL_CALLS -fPIC -DPREFIX='"'$(PREFIX)'"' -DLIBDIRNAME='"'$(LIBDIRNAME)'"'
+ LIB_LDFLAGS += -shared
+-LDFLAGS += -Wl,--version-script=libfaketime.map -lrt
++LDFLAGS += -Wl,--version-script=libfaketime.map 
+ LDADD += -ldl -lm -lpthread -lrt
+ 
+ SRC = libfaketime.c
diff --git a/pkgs/development/libraries/libfaketime/default.nix b/pkgs/development/libraries/libfaketime/default.nix
index 44a849f9d641..3e8c874d4449 100644
--- a/pkgs/development/libraries/libfaketime/default.nix
+++ b/pkgs/development/libraries/libfaketime/default.nix
@@ -25,6 +25,11 @@ stdenv.mkDerivation rec
     makeFlags="PREFIX=$out LIBDIRNAME=/lib"
     '';
 
+  patches = [
+    ./avoid-spurious-lrt.patch
+    ./no-date-in-gzip-man-page.patch
+  ];
+
   meta =
   {
     homepage = "https://github.com/wolfcw/libfaketime";
@@ -33,4 +38,4 @@ stdenv.mkDerivation rec
     platforms = stdenv.lib.platforms.linux;
     maintainers = [ ];
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/libraries/libfaketime/no-date-in-gzip-man-page.patch b/pkgs/development/libraries/libfaketime/no-date-in-gzip-man-page.patch
new file mode 100644
index 000000000000..7b7e362fbf0f
--- /dev/null
+++ b/pkgs/development/libraries/libfaketime/no-date-in-gzip-man-page.patch
@@ -0,0 +1,12 @@
+diff -ur libfaketime-0.9.5.orig/man/Makefile libfaketime-0.9.5/man/Makefile
+--- libfaketime-0.9.5.orig/man/Makefile	2013-10-13 11:19:30.000000000 +0200
++++ libfaketime-0.9.5/man/Makefile	2014-04-13 01:22:14.362296519 +0200
+@@ -6,7 +6,7 @@
+ 
+ install:
+ 	$(INSTALL) -Dm0644 faketime.1 "${DESTDIR}${PREFIX}/share/man/man1/faketime.1"
+-	gzip -f "${DESTDIR}${PREFIX}/share/man/man1/faketime.1"
++	gzip -9nf "${DESTDIR}${PREFIX}/share/man/man1/faketime.1"
+ 
+ uninstall:
+ 	rm -f "${DESTDIR}${PREFIX}/share/man/man1/faketime.1.gz"
