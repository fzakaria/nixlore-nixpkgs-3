From: "Marko Durkovic" <marko@miding.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/41] cygwin: bump boehm-gc version and add cygwin patch
Date: Tue, 26 May 2015 10:35:16 +0000
Message-ID: <8003.patch.9633633cfc55@nixpkgs.nixlore.dev>
In-Reply-To: <8003@nixpkgs.nixlore.dev>
References: <8003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8003/commits/9633633cfc557cccc3fcd9f63378c9f79dad09a6
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/boehm-gc/cygwin64.patch         | 24 +++++++++++++++++++
 .../libraries/boehm-gc/default.nix            | 12 ++++++----
 2 files changed, 32 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/libraries/boehm-gc/cygwin64.patch

diff --git a/pkgs/development/libraries/boehm-gc/cygwin64.patch b/pkgs/development/libraries/boehm-gc/cygwin64.patch
new file mode 100644
index 000000000000..acf16b287e0e
--- /dev/null
+++ b/pkgs/development/libraries/boehm-gc/cygwin64.patch
@@ -0,0 +1,24 @@
+--- a/include/gc.h	2014-10-23 22:29:02.218800000 +0200
++++ b/include/gc.h	2014-10-23 22:40:39.882000000 +0200
+@@ -1593,6 +1593,13 @@
+ /* to GC_malloc() or GC_malloc_atomic().                                */
+ 
+ #if defined(__CYGWIN32__) || defined(__CYGWIN__)
++#ifdef __x86_64__
++  extern int __data_start__[], __data_end__[], __bss_start__[], __bss_end__[];
++# define GC_DATASTART ((GC_word)__data_start__ < (GC_word)__bss_start__ ? \
++                       (void *)__data_start__ : (void *)__bss_start__)
++# define GC_DATAEND ((GC_word)__data_end__ > (GC_word)__bss_end__ ? \
++                     (void *)__data_end__ : (void *)__bss_end__)
++#else
+   /* Similarly gnu-win32 DLLs need explicit initialization from the     */
+   /* main program, as does AIX.                                         */
+   extern int _data_start__[], _data_end__[], _bss_start__[], _bss_end__[];
+@@ -1600,6 +1607,7 @@
+                        (void *)_data_start__ : (void *)_bss_start__)
+ # define GC_DATAEND ((GC_word)_data_end__ > (GC_word)_bss_end__ ? \
+                      (void *)_data_end__ : (void *)_bss_end__)
++#endif
+ # define GC_INIT_CONF_ROOTS GC_add_roots(GC_DATASTART, GC_DATAEND); \
+                                  GC_gcollect() /* For blacklisting. */
+         /* Required at least if GC is in a DLL.  And doesn't hurt. */
diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
index d71440a61d87..f6ed95770886 100644
--- a/pkgs/development/libraries/boehm-gc/default.nix
+++ b/pkgs/development/libraries/boehm-gc/default.nix
@@ -1,13 +1,17 @@
-{ lib, stdenv, fetchurl, enableLargeConfig ? false }:
+{ lib, stdenv, fetchurl, enableLargeConfig ? false, pkgconfig, libatomic_ops }:
 
 stdenv.mkDerivation rec {
-  name = "boehm-gc-7.2f";
+  name = "boehm-gc-7.4.2";
 
   src = fetchurl {
-    url = http://www.hboehm.info/gc/gc_source/gc-7.2f.tar.gz;
-    sha256 = "119x7p1cqw40mpwj80xfq879l9m1dkc7vbc1f3bz3kvkf8bf6p16";
+    url = http://www.hboehm.info/gc/gc_source/gc-7.4.2.tar.gz;
+    sha256 = "18mg28rr6kwr5clc65k4l4hkyy4kd16amx831sjf8q2lqkbhlck3";
   };
 
+  buildInputs = [ pkgconfig libatomic_ops ];
+
+  patches = stdenv.lib.optional stdenv.isCygwin ./cygwin64.patch;
+
   configureFlags =
     [ "--enable-cplusplus" ]
     ++ lib.optional enableLargeConfig "--enable-large-config";
