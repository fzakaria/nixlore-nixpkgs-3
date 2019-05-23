From: "Travis Athougies" <iammisc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/80] More kite changes
Date: Thu, 23 May 2019 20:54:14 +0000
Message-ID: <61972.patch.1facc908aa2b@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/1facc908aa2b8ba549749262bb41fb2abcbe0479
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/meson/builder.nix    |  34 ++
 .../tools/build-managers/meson/default.nix    |  25 +-
 .../tools/build-managers/meson/setup-hook.sh  |   3 +-
 pkgs/os-specific/linux/fuse/common.nix        |   4 +-
 .../0001-Add-qsort_r-when-not-available.patch | 278 +++++++++++
 .../0002-Add-comparison_fn_t-check.patch      |  57 +++
 ...en-secure-versions-are-not-available.patch |  25 +
 .../systemd/0004-Check-for-printf.h.patch     | 433 ++++++++++++++++++
 .../systemd/0005-Check-for-strndupa.patch     |  49 ++
 ...on-t-include-gshadow.h-when-disabled.patch |  35 ++
 .../0007-Don-t-use-GLOB_ALTDIRFUNC.patch      |  45 ++
 .../systemd/0008-Check-for-FTW_STOP.patch     |  41 ++
 .../0009-Avoid-name-overlap-with-ethhdr.patch |  56 +++
 ...10-Allow-option-to-disable-pid-cache.patch |  63 +++
 .../0010-Avoid-name-overlap-with-ethhdr.patch |  26 ++
 ...11-Allow-option-to-disable-pid-cache.patch |  63 +++
 ...011-Include-missing.h-in-uid-range.c.patch |  24 +
 .../linux/systemd/0012-Fix-mount-setup.patch  |  44 ++
 ...012-Include-missing.h-in-uid-range.c.patch |  24 +
 .../linux/systemd/0013-Fix-mount-setup.patch  |  44 ++
 .../systemd/0013-add-ULONG_LONG_MAX.patch     |  27 ++
 ...wdb-don-t-use-glibc-specific-qsort_r.patch |  58 +++
 pkgs/os-specific/linux/systemd/default.nix    |  53 ++-
 pkgs/tools/compression/zstd/default.nix       |   9 +-
 .../compression/zstd/zstd-no-backtraces.patch |  30 ++
 pkgs/top-level/all-packages.nix               |   1 +
 26 files changed, 1513 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/meson/builder.nix
 create mode 100644 pkgs/os-specific/linux/systemd/0001-Add-qsort_r-when-not-available.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0002-Add-comparison_fn_t-check.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0003-Use-getenv-when-secure-versions-are-not-available.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0004-Check-for-printf.h.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0005-Check-for-strndupa.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0006-Don-t-include-gshadow.h-when-disabled.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0007-Don-t-use-GLOB_ALTDIRFUNC.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0008-Check-for-FTW_STOP.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0009-Avoid-name-overlap-with-ethhdr.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0010-Allow-option-to-disable-pid-cache.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0010-Avoid-name-overlap-with-ethhdr.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0011-Allow-option-to-disable-pid-cache.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0011-Include-missing.h-in-uid-range.c.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0012-Fix-mount-setup.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0012-Include-missing.h-in-uid-range.c.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0013-Fix-mount-setup.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0013-add-ULONG_LONG_MAX.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0015-hwdb-don-t-use-glibc-specific-qsort_r.patch
 create mode 100644 pkgs/tools/compression/zstd/zstd-no-backtraces.patch

diff --git a/pkgs/development/tools/build-managers/meson/builder.nix b/pkgs/development/tools/build-managers/meson/builder.nix
new file mode 100644
index 000000000000..1847b14225c4
--- /dev/null
+++ b/pkgs/development/tools/build-managers/meson/builder.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib, meson, coreutils, writeTextDir, buildPackages }:
+
+stdenv.mkDerivation rec {
+  name = "meson-builder-${meson.version}";
+
+  unpackPhase = "true";
+  installPhase = "true";
+
+  setupHook = ./setup-hook.sh;
+
+  nativeBuildInputs = [ meson coreutils ];
+  crossFile =
+    writeTextDir "cross-file.conf" ''
+    [binaries]
+    c = '${stdenv.cc.targetPrefix}cc'
+    cpp = '${stdenv.cc.targetPrefix}c++'
+    ar = '${stdenv.cc.bintools.targetPrefix}ar'
+    strip = '${stdenv.cc.bintools.targetPrefix}strip'
+    pkgconfig = 'pkg-config'
+
+    [properties]
+    needs_exe_wrapper = true
+
+    [host_machine]
+    system = '${stdenv.targetPlatform.parsed.kernel.name}'
+    cpu_family = '${stdenv.targetPlatform.parsed.cpu.family}'
+    cpu = '${stdenv.targetPlatform.parsed.cpu.name}'
+    endian = ${if stdenv.targetPlatform.isLittleEndian then "'little'" else "'big'"}
+  '';
+
+  isCross = stdenv.buildPlatform != stdenv.hostPlatform;
+
+  inherit (buildPackages.stdenv) cc;
+}
diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
index 67144db82d3c..789d54e8a50c 100644
--- a/pkgs/development/tools/build-managers/meson/default.nix
+++ b/pkgs/development/tools/build-managers/meson/default.nix
@@ -1,4 +1,4 @@
-{ lib, python3Packages, stdenv, writeTextDir, substituteAll }:
+{ lib, python3Packages, stdenv, substituteAll }:
 
 python3Packages.buildPythonApplication rec {
   version = "0.46.1";
@@ -43,27 +43,6 @@ python3Packages.buildPythonApplication rec {
     })
   ];
 
-  setupHook = ./setup-hook.sh;
-
-  crossFile =
-    writeTextDir "cross-file.conf" ''
-    [binaries]
-    c = '${stdenv.cc.targetPrefix}cc'
-    cpp = '${stdenv.cc.targetPrefix}c++'
-    ar = '${stdenv.cc.bintools.targetPrefix}ar'
-    strip = '${stdenv.cc.bintools.targetPrefix}strip'
-    pkgconfig = 'pkg-config'
-
-    [properties]
-    needs_exe_wrapper = true
-
-    [host_machine]
-    system = '${stdenv.targetPlatform.parsed.kernel.name}'
-    cpu_family = '${stdenv.targetPlatform.parsed.cpu.family}'
-    cpu = '${stdenv.targetPlatform.parsed.cpu.name}'
-    endian = ${if stdenv.targetPlatform.isLittleEndian then "'little'" else "'big'"}
-  '';
-
   # 0.45 update enabled tests but they are failing
   doCheck = false;
   # checkInputs = [ ninja pkgconfig ];
@@ -71,8 +50,6 @@ python3Packages.buildPythonApplication rec {
 
   inherit (stdenv) cc;
 
-  isCross = stdenv.buildPlatform != stdenv.hostPlatform;
-
   meta = with lib; {
     homepage = http://mesonbuild.com;
     description = "SCons-like build system that use python as a front-end language and Ninja as a building backend";
diff --git a/pkgs/development/tools/build-managers/meson/setup-hook.sh b/pkgs/development/tools/build-managers/meson/setup-hook.sh
index f6a072974c07..6438024df1f9 100644
--- a/pkgs/development/tools/build-managers/meson/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/meson/setup-hook.sh
@@ -6,9 +6,8 @@ mesonConfigurePhase() {
     fi
 
     # Build release by default.
-    echo "Meson target $targetOffset"
     if [ -n "@isCross@" ]; then
-      echo "meson is cross-compiling this package"
+      echo "meson is cross-compiling this package with @crossFile@/cross-file.conf"
       crossMesonFlags="--cross-file=@crossFile@/cross-file.conf"
     fi
 
diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
index 9c3f604ef6e4..d3d87a2f2192 100644
--- a/pkgs/os-specific/linux/fuse/common.nix
+++ b/pkgs/os-specific/linux/fuse/common.nix
@@ -2,7 +2,7 @@
 
 { stdenv, fetchFromGitHub, fetchpatch
 , fusePackages, utillinux, gettext
-, meson, ninja, pkgconfig
+, meson, mesonBuilder, ninja, pkgconfig
 , autoreconfHook
 , python3Packages, which
 }:
@@ -33,7 +33,7 @@ in stdenv.mkDerivation rec {
   nativeBuildInputs = if isFuse3
     then [ meson ninja pkgconfig ]
     else [ autoreconfHook gettext ];
-  buildInputs = if isFuse3 then [ meson.setupHook ] else meson;
+  buildInputs = if isFuse3 then [ mesonBuilder ] else [];
 
   outputs = [ "out" ] ++ stdenv.lib.optional isFuse3 "common";
 
diff --git a/pkgs/os-specific/linux/systemd/0001-Add-qsort_r-when-not-available.patch b/pkgs/os-specific/linux/systemd/0001-Add-qsort_r-when-not-available.patch
new file mode 100644
index 000000000000..5c7c919d1609
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0001-Add-qsort_r-when-not-available.patch
@@ -0,0 +1,278 @@
+From fb68759696fdeef04062dbde9f639f578158e9d8 Mon Sep 17 00:00:00 2001
+From: Travis Athougies <iammisc@gmail.com>
+Date: Mon, 22 Oct 2018 18:13:32 -0700
+Subject: [PATCH 01/13] Add qsort_r when not available
+
+---
+ meson.build      |   2 +-
+ src/basic/util.c | 228 +++++++++++++++++++++++++++++++++++++++++++++++++++++++
+ src/basic/util.h |   4 +
+ 3 files changed, 233 insertions(+), 1 deletion(-)
+
+diff --git a/meson.build b/meson.build
+index 885498148..a7e08067e 100644
+--- a/meson.build
++++ b/meson.build
+@@ -473,7 +473,7 @@ foreach decl : [['IFLA_INET6_ADDR_GEN_MODE',         'linux/if_link.h'],
+         conf.set10('HAVE_' + decl[0], have)
+ endforeach
+ 
+-foreach ident : ['secure_getenv', '__secure_getenv']
++foreach ident : ['secure_getenv', '__secure_getenv', 'qsort_r']
+         conf.set10('HAVE_' + ident.to_upper(), cc.has_function(ident))
+ endforeach
+ 
+diff --git a/src/basic/util.c b/src/basic/util.c
+index 8f2d6061d..2c55efe3c 100644
+--- a/src/basic/util.c
++++ b/src/basic/util.c
+@@ -621,3 +621,231 @@ void disable_coredumps(void) {
+         if (r < 0)
+                 log_debug_errno(r, "Failed to turn off coredumps, ignoring: %m");
+ }
++
++#if ! HAVE_QSORT_R
++/* Copyright (C) 2011 by Valentin Ochs
++ *
++ * Permission is hereby granted, free of charge, to any person obtaining a copy
++ * of this software and associated documentation files (the "Software"), to
++ * deal in the Software without restriction, including without limitation the
++ * rights to use, copy, modify, merge, publish, distribute, sublicense, and/or
++ * sell copies of the Software, and to permit persons to whom the Software is
++ * furnished to do so, subject to the following conditions:
++ *
++ * The above copyright notice and this permission notice shall be included in
++ * all copies or substantial portions of the Software.
++ *
++ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
++ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
++ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
++ * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
++ * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
++ * FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS
++ * IN THE SOFTWARE.
++ */
++
++/* Minor changes by Rich Felker for integration in musl, 2011-04-27. */
++
++/* Smoothsort, an adaptive variant of Heapsort.  Memory usage: O(1).
++   Run time: Worst case O(n log n), close to O(n) in the mostly-sorted case. */
++
++#include <stdint.h>
++#include <stdlib.h>
++#include <string.h>
++
++typedef int (*cmpfun)(const void *, const void *, void *);
++
++static inline int a_ctz_l(unsigned long x)
++{
++	static const char debruijn32[32] = {
++		0, 1, 23, 2, 29, 24, 19, 3, 30, 27, 25, 11, 20, 8, 4, 13,
++		31, 22, 28, 18, 26, 10, 7, 12, 21, 17, 9, 6, 16, 5, 15, 14
++	};
++	return debruijn32[(x&-x)*0x076be629 >> 27];
++}
++
++static inline int pntz(size_t p[2]) {
++        int r = a_ctz_l(p[0] - 1);
++        if(r != 0 || (r = 8*sizeof(size_t) + a_ctz_l(p[1])) != 8*sizeof(size_t)) {
++                return r;
++        }
++        return 0;
++}
++
++static void cycle(size_t width, unsigned char* ar[], int n)
++{
++        unsigned char tmp[256];
++        size_t l;
++        int i;
++
++        if(n < 2) {
++                return;
++        }
++
++        ar[n] = tmp;
++        while(width) {
++                l = sizeof(tmp) < width ? sizeof(tmp) : width;
++                memcpy(ar[n], ar[0], l);
++                for(i = 0; i < n; i++) {
++                        memcpy(ar[i], ar[i + 1], l);
++                        ar[i] += l;
++                }
++                width -= l;
++        }
++}
++
++/* shl() and shr() need n > 0 */
++static inline void shl(size_t p[2], int n)
++{
++        if(n >= 8 * sizeof(size_t)) {
++                n -= 8 * sizeof(size_t);
++                p[1] = p[0];
++                p[0] = 0;
++        }
++        p[1] <<= n;
++        p[1] |= p[0] >> (sizeof(size_t) * 8 - n);
++        p[0] <<= n;
++}
++
++static inline void shr(size_t p[2], int n)
++{
++        if(n >= 8 * sizeof(size_t)) {
++                n -= 8 * sizeof(size_t);
++                p[0] = p[1];
++                p[1] = 0;
++        }
++        p[0] >>= n;
++        p[0] |= p[1] << (sizeof(size_t) * 8 - n);
++        p[1] >>= n;
++}
++
++static void sift(unsigned char *head, size_t width, cmpfun cmp, int pshift, size_t lp[], void *user_data)
++{
++        unsigned char *rt, *lf;
++        unsigned char *ar[14 * sizeof(size_t) + 1];
++        int i = 1;
++
++        ar[0] = head;
++        while(pshift > 1) {
++                rt = head - width;
++                lf = head - width - lp[pshift - 2];
++
++                if((*cmp)(ar[0], lf, user_data) >= 0 &&
++                   (*cmp)(ar[0], rt, user_data) >= 0) {
++                        break;
++                }
++                if((*cmp)(lf, rt, user_data) >= 0) {
++                        ar[i++] = lf;
++                        head = lf;
++                        pshift -= 1;
++                } else {
++                        ar[i++] = rt;
++                        head = rt;
++                        pshift -= 2;
++                }
++        }
++        cycle(width, ar, i);
++}
++
++static void trinkle(unsigned char *head, size_t width, cmpfun cmp, size_t pp[2], int pshift, int trusty, size_t lp[], void *user_data)
++{
++        unsigned char *stepson,
++                      *rt, *lf;
++        size_t p[2];
++        unsigned char *ar[14 * sizeof(size_t) + 1];
++        int i = 1;
++        int trail;
++
++        p[0] = pp[0];
++        p[1] = pp[1];
++
++        ar[0] = head;
++        while(p[0] != 1 || p[1] != 0) {
++                stepson = head - lp[pshift];
++                if((*cmp)(stepson, ar[0], user_data) <= 0) {
++                        break;
++                }
++                if(!trusty && pshift > 1) {
++                        rt = head - width;
++                        lf = head - width - lp[pshift - 2];
++                        if((*cmp)(rt, stepson, user_data) >= 0 || (*cmp)(lf, stepson, user_data) >= 0) {
++                                break;
++                        }
++                }
++
++                ar[i++] = stepson;
++                head = stepson;
++                trail = pntz(p);
++                shr(p, trail);
++                pshift += trail;
++                trusty = 0;
++        }
++        if(!trusty) {
++                cycle(width, ar, i);
++                sift(head, width, cmp, pshift, lp, user_data);
++        }
++}
++
++void qsort_r(void *base, size_t nel, size_t width, cmpfun cmp, void *user_data)
++{
++        size_t lp[12*sizeof(size_t)];
++        size_t i, size = width * nel;
++        unsigned char *head, *high;
++        size_t p[2] = {1, 0};
++        int pshift = 1;
++        int trail;
++
++        if (!size) return;
++
++        head = base;
++        high = head + size - width;
++
++        /* Precompute Leonardo numbers, scaled by element width */
++        for(lp[0]=lp[1]=width, i=2; (lp[i]=lp[i-2]+lp[i-1]+width) < size; i++);
++
++        while(head < high) {
++                if((p[0] & 3) == 3) {
++                        sift(head, width, cmp, pshift, lp, user_data);
++                        shr(p, 2);
++                        pshift += 2;
++                } else {
++                        if(lp[pshift - 1] >= high - head) {
++                                trinkle(head, width, cmp, p, pshift, 0, lp, user_data);
++                        } else {
++                                sift(head, width, cmp, pshift, lp, user_data);
++                        }
++
++                        if(pshift == 1) {
++                                shl(p, 1);
++                                pshift = 0;
++                        } else {
++                                shl(p, pshift - 1);
++                                pshift = 1;
++                        }
++                }
++
++                p[0] |= 1;
++                head += width;
++        }
++
++        trinkle(head, width, cmp, p, pshift, 0, lp, user_data);
++
++        while(pshift != 1 || p[0] != 1 || p[1] != 0) {
++                if(pshift <= 1) {
++                        trail = pntz(p);
++                        shr(p, trail);
++                        pshift += trail;
++                } else {
++                        shl(p, 2);
++                        pshift -= 2;
++                        p[0] ^= 7;
++                        shr(p, 1);
++                        trinkle(head - lp[pshift] - width, width, cmp, p, pshift + 1, 1, lp, user_data);
++                        shl(p, 1);
++                        p[0] |= 1;
++                        trinkle(head - width, width, cmp, p, pshift, 1, lp, user_data);
++                }
++                head -= width;
++        }
++}
++#endif
+diff --git a/src/basic/util.h b/src/basic/util.h
+index 9699d228f..aa77e4cc8 100644
+--- a/src/basic/util.h
++++ b/src/basic/util.h
+@@ -105,6 +105,10 @@ static inline void qsort_safe(void *base, size_t nmemb, size_t size, comparison_
+                 qsort_safe((p), (n), sizeof((p)[0]), (__compar_fn_t) _func_); \
+         })
+ 
++#if ! HAVE_QSORT_R
++void qsort_r(void *base, size_t nmemb, size_t size, int (*compar)(const void*, const void*, void*), void *userdata);
++#endif
++
+ static inline void qsort_r_safe(void *base, size_t nmemb, size_t size, int (*compar)(const void*, const void*, void*), void *userdata) {
+         if (nmemb <= 1)
+                 return;
+-- 
+2.16.4
+
diff --git a/pkgs/os-specific/linux/systemd/0002-Add-comparison_fn_t-check.patch b/pkgs/os-specific/linux/systemd/0002-Add-comparison_fn_t-check.patch
new file mode 100644
index 000000000000..26ba28a0238d
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0002-Add-comparison_fn_t-check.patch
@@ -0,0 +1,57 @@
+From deaa345ba610c824fd9d2e702c25f00c4a636f04 Mon Sep 17 00:00:00 2001
+From: Travis Athougies <iammisc@gmail.com>
+Date: Mon, 22 Oct 2018 18:18:15 -0700
+Subject: [PATCH 02/13] Add comparison_fn_t check
+
+---
+ meson.build      | 2 ++
+ src/basic/util.h | 6 ++++++
+ 2 files changed, 8 insertions(+)
+
+diff --git a/meson.build b/meson.build
+index a7e08067e..e04f240a9 100644
+--- a/meson.build
++++ b/meson.build
+@@ -426,6 +426,7 @@ decl_headers = '''
+ #include <linux/fib_rules.h>
+ #include <linux/stat.h>
+ #include <sys/stat.h>
++#include <stdlib.h>
+ '''
+ # FIXME: key_serial_t is only defined in keyutils.h, this is bound to fail
+ 
+@@ -435,6 +436,7 @@ foreach decl : ['char16_t',
+                 'struct ethtool_link_settings',
+                 'struct fib_rule_uid_range',
+                 'struct statx',
++                'comparison_fn_t'
+                ]
+ 
+         # We get -1 if the size cannot be determined
+diff --git a/src/basic/util.h b/src/basic/util.h
+index aa77e4cc8..3d6f6d017 100644
+--- a/src/basic/util.h
++++ b/src/basic/util.h
+@@ -72,6 +72,11 @@ void *xbsearch_r(const void *key, const void *base, size_t nmemb, size_t size,
+                  int (*compar) (const void *, const void *, void *),
+                  void *arg);
+ 
++#if ! HAVE_COMPARISON_FN_T
++typedef int(*comparison_fn_t)(const void *, const void *);
++typedef comparison_fn_t __compar_fn_t;
++#endif
++
+ /**
+  * Normal bsearch requires base to be nonnull. Here were require
+  * that only if nmemb > 0.
+@@ -85,6 +90,7 @@ static inline void* bsearch_safe(const void *key, const void *base,
+         return bsearch(key, base, nmemb, size, compar);
+ }
+ 
++
+ /**
+  * Normal qsort requires base to be nonnull. Here were require
+  * that only if nmemb > 0.
+-- 
+2.16.4
+
diff --git a/pkgs/os-specific/linux/systemd/0003-Use-getenv-when-secure-versions-are-not-available.patch b/pkgs/os-specific/linux/systemd/0003-Use-getenv-when-secure-versions-are-not-available.patch
new file mode 100644
index 000000000000..005f3fc91d23
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0003-Use-getenv-when-secure-versions-are-not-available.patch
@@ -0,0 +1,25 @@
+From 46bff6b7b77669e5621fe356fa8c77d3bc69dbf6 Mon Sep 17 00:00:00 2001
+From: Travis Athougies <iammisc@gmail.com>
+Date: Mon, 22 Oct 2018 18:22:32 -0700
+Subject: [PATCH 03/13] Use getenv when secure versions are not available
+
+---
+ src/basic/missing.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/basic/missing.h b/src/basic/missing.h
+index 71a07d057..0e33abb9f 100644
+--- a/src/basic/missing.h
++++ b/src/basic/missing.h
+@@ -592,7 +592,7 @@ struct btrfs_ioctl_quota_ctl_args {
+ #  if HAVE___SECURE_GETENV
+ #    define secure_getenv __secure_getenv
+ #  else
+-#    error "neither secure_getenv nor __secure_getenv are available"
++#    define secure_getenv getenv
+ #  endif
+ #endif
+ 
+-- 
+2.16.4
+
diff --git a/pkgs/os-specific/linux/systemd/0004-Check-for-printf.h.patch b/pkgs/os-specific/linux/systemd/0004-Check-for-printf.h.patch
new file mode 100644
index 000000000000..0051b0e4ccaf
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0004-Check-for-printf.h.patch
@@ -0,0 +1,433 @@
+From 958d4c2fe0d66fc5d6bbec266ec0fe1ceb8cb1af Mon Sep 17 00:00:00 2001
+From: Travis Athougies <iammisc@gmail.com>
+Date: Mon, 22 Oct 2018 18:40:21 -0700
+Subject: [PATCH 04/13] Check for printf.h
+
+---
+ meson.build                              |   1 +
+ src/basic/meson.build                    |   4 +
+ src/basic/parse-printf-format-internal.h |  51 ++++++
+ src/basic/parse-printf-format.c          | 273 +++++++++++++++++++++++++++++++
+ src/basic/parse-printf-format.h          |   5 +
+ src/basic/stdio-util.h                   |   2 +-
+ src/journal/journal-send.c               |   2 +-
+ 7 files changed, 336 insertions(+), 2 deletions(-)
+ create mode 100644 src/basic/parse-printf-format-internal.h
+ create mode 100644 src/basic/parse-printf-format.c
+ create mode 100644 src/basic/parse-printf-format.h
+
+diff --git a/meson.build b/meson.build
+index e04f240a9..771aa596a 100644
+--- a/meson.build
++++ b/meson.build
+@@ -503,6 +503,7 @@ foreach ident : [
+                                  #include <unistd.h>'''],
+         ['explicit_bzero' ,   '''#include <string.h>'''],
+         ['reallocarray',      '''#include <malloc.h>'''],
++        ['parse_printf_format', '''#include <printf.h>''']
+ ]
+ 
+         have = cc.has_function(ident[0], prefix : ident[1], args : '-D_GNU_SOURCE')
+diff --git a/src/basic/meson.build b/src/basic/meson.build
+index 31625b178..b9232aedd 100644
+--- a/src/basic/meson.build
++++ b/src/basic/meson.build
+@@ -301,6 +301,10 @@ foreach item : [['af',     af_list_txt,     'af',         ''],
+         generated_gperf_headers += [target1, target2]
+ endforeach
+ 
++if conf.get('HAVE_PARSE_PRINTF_FORMAT') == 0
++        basic_sources += files('parse-printf-format.c')
++endif
++
+ basic_sources += [missing_h] + generated_gperf_headers
+ basic_gcrypt_sources = files(
+         'gcrypt-util.c',
+diff --git a/src/basic/parse-printf-format-internal.h b/src/basic/parse-printf-format-internal.h
+new file mode 100644
+index 000000000..2d31858ba
+--- /dev/null
++++ b/src/basic/parse-printf-format-internal.h
+@@ -0,0 +1,51 @@
++/*-*- Mode: C; c-basic-offset: 8; indent-tabs-mode: nil -*-*/
++
++/***
++  This file is part of systemd.
++
++  Copyright 2014 Emil Renner Berthing <systemd@esmil.dk>
++
++  With parts from the GNU C Library
++  Copyright 1991-2014 Free Software Foundation, Inc.
++
++  systemd is free software; you can redistribute it and/or modify it
++  under the terms of the GNU Lesser General Public License as published by
++  the Free Software Foundation; either version 2.1 of the License, or
++  (at your option) any later version.
++
++  systemd is distributed in the hope that it will be useful, but
++  WITHOUT ANY WARRANTY; without even the implied warranty of
++  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU
++  Lesser General Public License for more details.
++
++  You should have received a copy of the GNU Lesser General Public License
++  along with systemd; If not, see <http://www.gnu.org/licenses/>.
++***/
++
++#pragma once
++
++#include "config.h"
++
++#include <stddef.h>
++
++enum {				/* C type: */
++  PA_INT,			/* int */
++  PA_CHAR,			/* int, cast to char */
++  PA_WCHAR,			/* wide char */
++  PA_STRING,			/* const char *, a '\0'-terminated string */
++  PA_WSTRING,			/* const wchar_t *, wide character string */
++  PA_POINTER,			/* void * */
++  PA_FLOAT,			/* float */
++  PA_DOUBLE,			/* double */
++  PA_LAST
++};
++
++/* Flag bits that can be set in a type returned by `parse_printf_format'.  */
++#define	PA_FLAG_MASK		0xff00
++#define	PA_FLAG_LONG_LONG	(1 << 8)
++#define	PA_FLAG_LONG_DOUBLE	PA_FLAG_LONG_LONG
++#define	PA_FLAG_LONG		(1 << 9)
++#define	PA_FLAG_SHORT		(1 << 10)
++#define	PA_FLAG_PTR		(1 << 11)
++
++size_t parse_printf_format(const char *fmt, size_t n, int *types);
+diff --git a/src/basic/parse-printf-format.c b/src/basic/parse-printf-format.c
+new file mode 100644
+index 000000000..49437e544
+--- /dev/null
++++ b/src/basic/parse-printf-format.c
+@@ -0,0 +1,273 @@
++/*-*- Mode: C; c-basic-offset: 8; indent-tabs-mode: nil -*-*/
++
++/***
++  This file is part of systemd.
++
++  Copyright 2014 Emil Renner Berthing <systemd@esmil.dk>
++
++  With parts from the musl C library
++  Copyright 2005-2014 Rich Felker, et al.
++
++  systemd is free software; you can redistribute it and/or modify it
++  under the terms of the GNU Lesser General Public License as published by
++  the Free Software Foundation; either version 2.1 of the License, or
++  (at your option) any later version.
++
++  systemd is distributed in the hope that it will be useful, but
++  WITHOUT ANY WARRANTY; without even the implied warranty of
++  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU
++  Lesser General Public License for more details.
++
++  You should have received a copy of the GNU Lesser General Public License
++  along with systemd; If not, see <http://www.gnu.org/licenses/>.
++***/
++
++#include <stddef.h>
++#include <string.h>
++
++#include "parse-printf-format.h"
++
++static const char *consume_nonarg(const char *fmt)
++{
++        do {
++                if (*fmt == '\0')
++                        return fmt;
++        } while (*fmt++ != '%');
++        return fmt;
++}
++
++static const char *consume_num(const char *fmt)
++{
++        for (;*fmt >= '0' && *fmt <= '9'; fmt++)
++                /* do nothing */;
++        return fmt;
++}
++
++static const char *consume_argn(const char *fmt, size_t *arg)
++{
++        const char *p = fmt;
++        size_t val = 0;
++
++        if (*p < '1' || *p > '9')
++                return fmt;
++        do {
++                val = 10*val + (*p++ - '0');
++        } while (*p >= '0' && *p <= '9');
++
++        if (*p != '$')
++                return fmt;
++        *arg = val;
++        return p+1;
++}
++
++static const char *consume_flags(const char *fmt)
++{
++        while (1) {
++                switch (*fmt) {
++                case '#':
++                case '0':
++                case '-':
++                case ' ':
++                case '+':
++                case '\'':
++                case 'I':
++                        fmt++;
++                        continue;
++                }
++                return fmt;
++        }
++}
++
++enum state {
++        BARE,
++        LPRE,
++        LLPRE,
++        HPRE,
++        HHPRE,
++        BIGLPRE,
++        ZTPRE,
++        JPRE,
++        STOP
++};
++
++enum type {
++        NONE,
++        PTR,
++        INT,
++        UINT,
++        ULLONG,
++        LONG,
++        ULONG,
++        SHORT,
++        USHORT,
++        CHAR,
++        UCHAR,
++        LLONG,
++        SIZET,
++        IMAX,
++        UMAX,
++        PDIFF,
++        UIPTR,
++        DBL,
++        LDBL,
++        MAXTYPE
++};
++
++static const short pa_types[MAXTYPE] = {
++        [NONE]   = PA_INT,
++        [PTR]    = PA_POINTER,
++        [INT]    = PA_INT,
++        [UINT]   = PA_INT,
++        [ULLONG] = PA_INT | PA_FLAG_LONG_LONG,
++        [LONG]   = PA_INT | PA_FLAG_LONG,
++        [ULONG]  = PA_INT | PA_FLAG_LONG,
++        [SHORT]  = PA_INT | PA_FLAG_SHORT,
++        [USHORT] = PA_INT | PA_FLAG_SHORT,
++        [CHAR]   = PA_CHAR,
++        [UCHAR]  = PA_CHAR,
++        [LLONG]  = PA_INT | PA_FLAG_LONG_LONG,
++        [SIZET]  = PA_INT | PA_FLAG_LONG,
++        [IMAX]   = PA_INT | PA_FLAG_LONG_LONG,
++        [UMAX]   = PA_INT | PA_FLAG_LONG_LONG,
++        [PDIFF]  = PA_INT | PA_FLAG_LONG_LONG,
++        [UIPTR]  = PA_INT | PA_FLAG_LONG,
++        [DBL]    = PA_DOUBLE,
++        [LDBL]   = PA_DOUBLE | PA_FLAG_LONG_DOUBLE
++};
++
++#define S(x) [(x)-'A']
++#define E(x) (STOP + (x))
++
++static const unsigned char states[]['z'-'A'+1] = {
++        { /* 0: bare types */
++                S('d') = E(INT), S('i') = E(INT),
++                S('o') = E(UINT),S('u') = E(UINT),S('x') = E(UINT), S('X') = E(UINT),
++                S('e') = E(DBL), S('f') = E(DBL), S('g') = E(DBL),  S('a') = E(DBL),
++                S('E') = E(DBL), S('F') = E(DBL), S('G') = E(DBL),  S('A') = E(DBL),
++                S('c') = E(CHAR),S('C') = E(INT),
++                S('s') = E(PTR), S('S') = E(PTR), S('p') = E(UIPTR),S('n') = E(PTR),
++                S('m') = E(NONE),
++                S('l') = LPRE,   S('h') = HPRE, S('L') = BIGLPRE,
++                S('z') = ZTPRE,  S('j') = JPRE, S('t') = ZTPRE
++        }, { /* 1: l-prefixed */
++                S('d') = E(LONG), S('i') = E(LONG),
++                S('o') = E(ULONG),S('u') = E(ULONG),S('x') = E(ULONG),S('X') = E(ULONG),
++                S('e') = E(DBL),  S('f') = E(DBL),  S('g') = E(DBL),  S('a') = E(DBL),
++                S('E') = E(DBL),  S('F') = E(DBL),  S('G') = E(DBL),  S('A') = E(DBL),
++                S('c') = E(INT),  S('s') = E(PTR),  S('n') = E(PTR),
++                S('l') = LLPRE
++        }, { /* 2: ll-prefixed */
++                S('d') = E(LLONG), S('i') = E(LLONG),
++                S('o') = E(ULLONG),S('u') = E(ULLONG),
++                S('x') = E(ULLONG),S('X') = E(ULLONG),
++                S('n') = E(PTR)
++        }, { /* 3: h-prefixed */
++                S('d') = E(SHORT), S('i') = E(SHORT),
++                S('o') = E(USHORT),S('u') = E(USHORT),
++                S('x') = E(USHORT),S('X') = E(USHORT),
++                S('n') = E(PTR),
++                S('h') = HHPRE
++        }, { /* 4: hh-prefixed */
++                S('d') = E(CHAR), S('i') = E(CHAR),
++                S('o') = E(UCHAR),S('u') = E(UCHAR),
++                S('x') = E(UCHAR),S('X') = E(UCHAR),
++                S('n') = E(PTR)
++        }, { /* 5: L-prefixed */
++                S('e') = E(LDBL),S('f') = E(LDBL),S('g') = E(LDBL), S('a') = E(LDBL),
++                S('E') = E(LDBL),S('F') = E(LDBL),S('G') = E(LDBL), S('A') = E(LDBL),
++                S('n') = E(PTR)
++        }, { /* 6: z- or t-prefixed (assumed to be same size) */
++                S('d') = E(PDIFF),S('i') = E(PDIFF),
++                S('o') = E(SIZET),S('u') = E(SIZET),
++                S('x') = E(SIZET),S('X') = E(SIZET),
++                S('n') = E(PTR)
++        }, { /* 7: j-prefixed */
++                S('d') = E(IMAX), S('i') = E(IMAX),
++                S('o') = E(UMAX), S('u') = E(UMAX),
++                S('x') = E(UMAX), S('X') = E(UMAX),
++                S('n') = E(PTR)
++        }
++};
++
++size_t parse_printf_format(const char *fmt, size_t n, int *types)
++{
++        size_t i = 0;
++        size_t last = 0;
++
++        memset(types, 0, n);
++
++        while (1) {
++                size_t arg;
++                unsigned int state;
++
++                fmt = consume_nonarg(fmt);
++                if (*fmt == '\0')
++                        break;
++                if (*fmt == '%') {
++                        fmt++;
++                        continue;
++                }
++                arg = 0;
++                fmt = consume_argn(fmt, &arg);
++                /* flags */
++                fmt = consume_flags(fmt);
++                /* width */
++                if (*fmt == '*') {
++                        size_t warg = 0;
++                        fmt = consume_argn(fmt+1, &warg);
++                        if (warg == 0)
++                                warg = ++i;
++                        if (warg > last)
++                                last = warg;
++                        if (warg <= n && types[warg-1] == NONE)
++                                types[warg-1] = INT;
++                } else
++                        fmt = consume_num(fmt);
++                /* precision */
++                if (*fmt == '.') {
++                        fmt++;
++                        if (*fmt == '*') {
++                                size_t parg = 0;
++                                fmt = consume_argn(fmt+1, &parg);
++                                if (parg == 0)
++                                        parg = ++i;
++                                if (parg > last)
++                                        last = parg;
++                                if (parg <= n && types[parg-1] == NONE)
++                                        types[parg-1] = INT;
++                        } else {
++                                if (*fmt == '-')
++                                        fmt++;
++                                fmt = consume_num(fmt);
++                        }
++                }
++                /* length modifier and conversion specifier */
++                state = BARE;
++                do {
++                        unsigned char c = *fmt++;
++
++                        if (c < 'A' || c > 'z')
++                                continue;
++                        state = states[state]S(c);
++                        if (state == 0)
++                                continue;
++                } while (state < STOP);
++
++                if (state == E(NONE))
++                        continue;
++
++                if (arg == 0)
++                        arg = ++i;
++                if (arg > last)
++                        last = arg;
++                if (arg <= n)
++                        types[arg-1] = state - STOP;
++        }
++
++        if (last > n)
++                last = n;
++        for (i = 0; i < last; i++)
++                types[i] = pa_types[types[i]];
++
++        return last;
++}
+diff --git a/src/basic/parse-printf-format.h b/src/basic/parse-printf-format.h
+new file mode 100644
+index 000000000..7adef12bc
+--- /dev/null
++++ b/src/basic/parse-printf-format.h
+@@ -0,0 +1,5 @@
++#if HAVE_PARSE_PRINTF_FORMAT
++#include <printf.h>
++#else
++#include "parse-printf-format-internal.h"
++#endif
+diff --git a/src/basic/stdio-util.h b/src/basic/stdio-util.h
+index 73c03274c..30192cd71 100644
+--- a/src/basic/stdio-util.h
++++ b/src/basic/stdio-util.h
+@@ -1,12 +1,12 @@
+ /* SPDX-License-Identifier: LGPL-2.1+ */
+ #pragma once
+ 
+-#include <printf.h>
+ #include <stdarg.h>
+ #include <stdio.h>
+ #include <sys/types.h>
+ 
+ #include "macro.h"
++#include "parse-printf-format.h"
+ 
+ #define snprintf_ok(buf, len, fmt, ...) \
+         ((size_t) snprintf(buf, len, fmt, __VA_ARGS__) < (len))
+diff --git a/src/journal/journal-send.c b/src/journal/journal-send.c
+index a0621524a..65bcbcd2e 100644
+--- a/src/journal/journal-send.c
++++ b/src/journal/journal-send.c
+@@ -2,7 +2,6 @@
+ 
+ #include <errno.h>
+ #include <fcntl.h>
+-#include <printf.h>
+ #include <stddef.h>
+ #include <sys/socket.h>
+ #include <sys/un.h>
+@@ -21,6 +20,7 @@
+ #include "stdio-util.h"
+ #include "string-util.h"
+ #include "util.h"
++#include "parse-printf-format.h"
+ 
+ #define SNDBUF_SIZE (8*1024*1024)
+ 
+-- 
+2.16.4
+
diff --git a/pkgs/os-specific/linux/systemd/0005-Check-for-strndupa.patch b/pkgs/os-specific/linux/systemd/0005-Check-for-strndupa.patch
new file mode 100644
index 000000000000..7a4b53f3dc73
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0005-Check-for-strndupa.patch
@@ -0,0 +1,49 @@
+From 14c7b3a2d4e5cd0e8206a93f34188d95f3a993d0 Mon Sep 17 00:00:00 2001
+From: Travis Athougies <iammisc@gmail.com>
+Date: Mon, 22 Oct 2018 18:45:54 -0700
+Subject: [PATCH 05/13] Check for strndupa
+
+---
+ meson.build         |  3 ++-
+ src/basic/missing.h | 11 +++++++++++
+ 2 files changed, 13 insertions(+), 1 deletion(-)
+
+diff --git a/meson.build b/meson.build
+index 771aa596a..932bf9712 100644
+--- a/meson.build
++++ b/meson.build
+@@ -503,7 +503,8 @@ foreach ident : [
+                                  #include <unistd.h>'''],
+         ['explicit_bzero' ,   '''#include <string.h>'''],
+         ['reallocarray',      '''#include <malloc.h>'''],
+-        ['parse_printf_format', '''#include <printf.h>''']
++        ['parse_printf_format', '''#include <printf.h>'''],
++        ['strndupa',          '''#include <string.h>''']
+ ]
+ 
+         have = cc.has_function(ident[0], prefix : ident[1], args : '-D_GNU_SOURCE')
+diff --git a/src/basic/missing.h b/src/basic/missing.h
+index 0e33abb9f..63e96b58f 100644
+--- a/src/basic/missing.h
++++ b/src/basic/missing.h
+@@ -596,6 +596,17 @@ struct btrfs_ioctl_quota_ctl_args {
+ #  endif
+ #endif
+ 
++#if ! HAVE_STRNDUPA
++#define strndupa(s, n)                          \
++        ({                                      \
++                const char *__old = (s);        \
++                size_t __len = strnlen(__old, (n));     \
++                char *__new = (char *)alloca(__len + 1);        \
++                __new[__len] = '\0';                            \
++                (char *)memcpy(__new, __old, __len);            \
++        })
++#endif
++
+ #ifndef CIFS_MAGIC_NUMBER
+ #  define CIFS_MAGIC_NUMBER 0xFF534D42
+ #endif
+-- 
+2.16.4
+
diff --git a/pkgs/os-specific/linux/systemd/0006-Don-t-include-gshadow.h-when-disabled.patch b/pkgs/os-specific/linux/systemd/0006-Don-t-include-gshadow.h-when-disabled.patch
new file mode 100644
index 000000000000..e4358bd3add8
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0006-Don-t-include-gshadow.h-when-disabled.patch
@@ -0,0 +1,35 @@
+From cc998253278d27090f250a71beecc5be5b0e9b01 Mon Sep 17 00:00:00 2001
+From: Travis Athougies <iammisc@gmail.com>
+Date: Mon, 22 Oct 2018 18:50:51 -0700
+Subject: [PATCH 06/13] Don't include gshadow.h when disabled
+
+---
+ src/basic/user-util.h | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/src/basic/user-util.h b/src/basic/user-util.h
+index b74f16885..c66fd29f1 100644
+--- a/src/basic/user-util.h
++++ b/src/basic/user-util.h
+@@ -2,7 +2,9 @@
+ #pragma once
+ 
+ #include <grp.h>
++#if ENABLE_GSHADOW
+ #include <gshadow.h>
++#endif
+ #include <pwd.h>
+ #include <shadow.h>
+ #include <stdbool.h>
+@@ -102,7 +104,7 @@ int fgetgrent_sane(FILE *stream, struct group **gr);
+ int putpwent_sane(const struct passwd *pw, FILE *stream);
+ int putspent_sane(const struct spwd *sp, FILE *stream);
+ int putgrent_sane(const struct group *gr, FILE *stream);
+-#ifdef ENABLE_GSHADOW
++#if ENABLE_GSHADOW
+ int fgetsgent_sane(FILE *stream, struct sgrp **sg);
+ int putsgent_sane(const struct sgrp *sg, FILE *stream);
+ #endif
+-- 
+2.16.4
+
diff --git a/pkgs/os-specific/linux/systemd/0007-Don-t-use-GLOB_ALTDIRFUNC.patch b/pkgs/os-specific/linux/systemd/0007-Don-t-use-GLOB_ALTDIRFUNC.patch
new file mode 100644
index 000000000000..78498e2f9bb2
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0007-Don-t-use-GLOB_ALTDIRFUNC.patch
@@ -0,0 +1,45 @@
+From 25589c8ca7b2509f0915cbc1a7f516bc50bb6bbc Mon Sep 17 00:00:00 2001
+From: Travis Athougies <iammisc@gmail.com>
+Date: Mon, 22 Oct 2018 19:11:54 -0700
+Subject: [PATCH 07/13] Don't use GLOB_ALTDIRFUNC
+
+---
+ src/basic/glob-util.c | 8 ++++++++
+ 1 file changed, 8 insertions(+)
+
+diff --git a/src/basic/glob-util.c b/src/basic/glob-util.c
+index 9fac676f2..81d19d40d 100644
+--- a/src/basic/glob-util.c
++++ b/src/basic/glob-util.c
+@@ -18,6 +18,7 @@ static void closedir_wrapper(void* v) {
+ int safe_glob(const char *path, int flags, glob_t *pglob) {
+         int k;
+ 
++#ifdef GLOB_ALTDIRFUNC
+         /* We want to set GLOB_ALTDIRFUNC ourselves, don't allow it to be set. */
+         assert(!(flags & GLOB_ALTDIRFUNC));
+ 
+@@ -34,6 +35,9 @@ int safe_glob(const char *path, int flags, glob_t *pglob) {
+ 
+         errno = 0;
+         k = glob(path, flags | GLOB_ALTDIRFUNC, NULL, pglob);
++#else
++        k = glob(path, flags, NULL, pglob);
++#endif
+ 
+         if (k == GLOB_NOMATCH)
+                 return -ENOENT;
+@@ -47,6 +51,10 @@ int safe_glob(const char *path, int flags, glob_t *pglob) {
+         return 0;
+ }
+ 
++#ifndef GLOB_BRACE
++#define GLOB_BRACE 0
++#endif
++
+ int glob_exists(const char *path) {
+         _cleanup_globfree_ glob_t g = {};
+         int k;
+-- 
+2.16.4
+
diff --git a/pkgs/os-specific/linux/systemd/0008-Check-for-FTW_STOP.patch b/pkgs/os-specific/linux/systemd/0008-Check-for-FTW_STOP.patch
new file mode 100644
index 000000000000..438a57e89c3f
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0008-Check-for-FTW_STOP.patch
@@ -0,0 +1,41 @@
+From e9a44c27dc155bf9613895efbeaaa27c0ebb13be Mon Sep 17 00:00:00 2001
+From: Travis Athougies <iammisc@gmail.com>
+Date: Mon, 22 Oct 2018 19:18:07 -0700
+Subject: [PATCH 08/13] Check for FTW_STOP
+
+---
+ meson.build         | 1 +
+ src/basic/missing.h | 5 +++++
+ 2 files changed, 6 insertions(+)
+
+diff --git a/meson.build b/meson.build
+index 932bf9712..827e07f3f 100644
+--- a/meson.build
++++ b/meson.build
+@@ -469,6 +469,7 @@ foreach decl : [['IFLA_INET6_ADDR_GEN_MODE',         'linux/if_link.h'],
+                 ['FRA_UID_RANGE',                    'linux/fib_rules.h'],
+                 ['LO_FLAGS_PARTSCAN',                'linux/loop.h'],
+                 ['VXCAN_INFO_PEER',                  'linux/can/vxcan.h'],
++                ['FTW_STOP',                         'ftw.h']
+                ]
+         prefix = decl.length() > 2 ? decl[2] : ''
+         have = cc.has_header_symbol(decl[1], decl[0], prefix : prefix)
+diff --git a/src/basic/missing.h b/src/basic/missing.h
+index 63e96b58f..114aa3960 100644
+--- a/src/basic/missing.h
++++ b/src/basic/missing.h
+@@ -596,6 +596,11 @@ struct btrfs_ioctl_quota_ctl_args {
+ #  endif
+ #endif
+ 
++#if ! HAVE_FTW_STOP
++#define FTW_STOP 1
++#define FTW_ACTIONRETVAL 0
++#endif
++
+ #if ! HAVE_STRNDUPA
+ #define strndupa(s, n)                          \
+         ({                                      \
+-- 
+2.16.4
+
diff --git a/pkgs/os-specific/linux/systemd/0009-Avoid-name-overlap-with-ethhdr.patch b/pkgs/os-specific/linux/systemd/0009-Avoid-name-overlap-with-ethhdr.patch
new file mode 100644
index 000000000000..7036209c2c2e
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0009-Avoid-name-overlap-with-ethhdr.patch
@@ -0,0 +1,56 @@
+From 52839a5720d7ee8a8c70623b2a6f2f4bfa45402c Mon Sep 17 00:00:00 2001
+From: Travis Athougies <iammisc@gmail.com>
+Date: Mon, 22 Oct 2018 19:38:45 -0700
+Subject: [PATCH 09/13] Avoid name overlap with ethhdr
+
+---
+ src/basic/missing.h         | 2 ++
+ src/network/netdev/tuntap.c | 2 ++
+ src/systemd/sd-netlink.h    | 2 ++
+ 3 files changed, 6 insertions(+)
+
+diff --git a/src/basic/missing.h b/src/basic/missing.h
+index 114aa3960..484e0378d 100644
+--- a/src/basic/missing.h
++++ b/src/basic/missing.h
+@@ -16,7 +16,9 @@
+ #include <linux/oom.h>
+ #include <linux/rtnetlink.h>
+ #include <linux/stat.h>
++#define ethhdr ethhdr_gcc
+ #include <net/ethernet.h>
++#undef ethhdr
+ #include <stdlib.h>
+ #include <sys/resource.h>
+ #include <sys/socket.h>
+diff --git a/src/network/netdev/tuntap.c b/src/network/netdev/tuntap.c
+index 21fb7ab06..d59027134 100644
+--- a/src/network/netdev/tuntap.c
++++ b/src/network/netdev/tuntap.c
+@@ -4,7 +4,9 @@
+ #include <fcntl.h>
+ #include <linux/if_tun.h>
+ #include <net/if.h>
++#define ethhdr ethhdr_gcc
+ #include <netinet/if_ether.h>
++#undef ethhdr
+ #include <sys/ioctl.h>
+ #include <sys/stat.h>
+ #include <sys/types.h>
+diff --git a/src/systemd/sd-netlink.h b/src/systemd/sd-netlink.h
+index 51f0fa16b..d2cb5dc6c 100644
+--- a/src/systemd/sd-netlink.h
++++ b/src/systemd/sd-netlink.h
+@@ -18,7 +18,9 @@
+ ***/
+ 
+ #include <inttypes.h>
++#define ethhdr ethhdr_gcc
+ #include <netinet/ether.h>
++#undef ethhdr
+ #include <netinet/in.h>
+ #include <linux/rtnetlink.h>
+ #include <linux/neighbour.h>
+-- 
+2.16.4
+
diff --git a/pkgs/os-specific/linux/systemd/0010-Allow-option-to-disable-pid-cache.patch b/pkgs/os-specific/linux/systemd/0010-Allow-option-to-disable-pid-cache.patch
new file mode 100644
index 000000000000..adebbcab1253
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0010-Allow-option-to-disable-pid-cache.patch
@@ -0,0 +1,63 @@
+From b5aef0f3d38385e18c75470b098eaec5d5464420 Mon Sep 17 00:00:00 2001
+From: Travis Athougies <iammisc@gmail.com>
+Date: Mon, 22 Oct 2018 19:57:45 -0700
+Subject: [PATCH 10/13] Allow option to disable pid cache
+
+---
+ meson.build              | 3 ++-
+ meson_options.txt        | 3 +++
+ src/basic/process-util.c | 6 ++++++
+ 3 files changed, 11 insertions(+), 1 deletion(-)
+
+diff --git a/meson.build b/meson.build
+index 827e07f3f..ce28f9702 100644
+--- a/meson.build
++++ b/meson.build
+@@ -1229,7 +1229,8 @@ foreach term : ['utmp',
+                 'smack',
+                 'gshadow',
+                 'idn',
+-                'nss-systemd']
++                'nss-systemd',
++                'pidcache']
+         have = get_option(term)
+         name = 'ENABLE_' + term.underscorify().to_upper()
+         conf.set10(name, have)
+diff --git a/meson_options.txt b/meson_options.txt
+index 16c1f2b2f..c2dd3361b 100644
+--- a/meson_options.txt
++++ b/meson_options.txt
+@@ -315,3 +315,6 @@ option('oss-fuzz', type : 'boolean', value : 'false',
+        description : 'build against oss-fuzz')
+ option('llvm-fuzz', type : 'boolean', value : 'false',
+        description : 'build against LLVM libFuzzer')
++
++option('pidcache', type : 'boolean', value: 'true',
++       description : 'whether to enable the pid cache')
+diff --git a/src/basic/process-util.c b/src/basic/process-util.c
+index 0a4f917cb..4be1eb73e 100644
+--- a/src/basic/process-util.c
++++ b/src/basic/process-util.c
+@@ -1156,6 +1156,7 @@ void reset_cached_pid(void) {
+ extern int __register_atfork(void (*prepare) (void), void (*parent) (void), void (*child) (void), void * __dso_handle);
+ extern void* __dso_handle __attribute__ ((__weak__));
+ 
++#if ENABLE_PIDCACHE
+ pid_t getpid_cached(void) {
+         static bool installed = false;
+         pid_t current_value;
+@@ -1203,6 +1204,11 @@ pid_t getpid_cached(void) {
+                 return current_value;
+         }
+ }
++#else
++pid_t getpid_cached(void) {
++        return raw_getpid();
++}
++#endif
+ 
+ int must_be_root(void) {
+ 
+-- 
+2.16.4
+
diff --git a/pkgs/os-specific/linux/systemd/0010-Avoid-name-overlap-with-ethhdr.patch b/pkgs/os-specific/linux/systemd/0010-Avoid-name-overlap-with-ethhdr.patch
new file mode 100644
index 000000000000..a2fd1e38543f
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0010-Avoid-name-overlap-with-ethhdr.patch
@@ -0,0 +1,26 @@
+From 7525597ea6e06eee45df76e9b5c225bff25820b0 Mon Sep 17 00:00:00 2001
+From: Travis Athougies <iammisc@gmail.com>
+Date: Mon, 22 Oct 2018 19:38:45 -0700
+Subject: [PATCH 10/13] Avoid name overlap with ethhdr
+
+---
+ src/basic/missing.h | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/src/basic/missing.h b/src/basic/missing.h
+index 114aa3960..484e0378d 100644
+--- a/src/basic/missing.h
++++ b/src/basic/missing.h
+@@ -16,7 +16,9 @@
+ #include <linux/oom.h>
+ #include <linux/rtnetlink.h>
+ #include <linux/stat.h>
++#define ethhdr ethhdr_gcc
+ #include <net/ethernet.h>
++#undef ethhdr
+ #include <stdlib.h>
+ #include <sys/resource.h>
+ #include <sys/socket.h>
+-- 
+2.16.4
+
diff --git a/pkgs/os-specific/linux/systemd/0011-Allow-option-to-disable-pid-cache.patch b/pkgs/os-specific/linux/systemd/0011-Allow-option-to-disable-pid-cache.patch
new file mode 100644
index 000000000000..0fe37adf1c9e
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0011-Allow-option-to-disable-pid-cache.patch
@@ -0,0 +1,63 @@
+From 8f8101b30618dbdb096c543a4bb784ab8c0d93a0 Mon Sep 17 00:00:00 2001
+From: Travis Athougies <iammisc@gmail.com>
+Date: Mon, 22 Oct 2018 19:57:45 -0700
+Subject: [PATCH 11/13] Allow option to disable pid cache
+
+---
+ meson.build              | 3 ++-
+ meson_options.txt        | 3 +++
+ src/basic/process-util.c | 6 ++++++
+ 3 files changed, 11 insertions(+), 1 deletion(-)
+
+diff --git a/meson.build b/meson.build
+index 827e07f3f..ce28f9702 100644
+--- a/meson.build
++++ b/meson.build
+@@ -1229,7 +1229,8 @@ foreach term : ['utmp',
+                 'smack',
+                 'gshadow',
+                 'idn',
+-                'nss-systemd']
++                'nss-systemd',
++                'pidcache']
+         have = get_option(term)
+         name = 'ENABLE_' + term.underscorify().to_upper()
+         conf.set10(name, have)
+diff --git a/meson_options.txt b/meson_options.txt
+index 16c1f2b2f..c2dd3361b 100644
+--- a/meson_options.txt
++++ b/meson_options.txt
+@@ -315,3 +315,6 @@ option('oss-fuzz', type : 'boolean', value : 'false',
+        description : 'build against oss-fuzz')
+ option('llvm-fuzz', type : 'boolean', value : 'false',
+        description : 'build against LLVM libFuzzer')
++
++option('pidcache', type : 'boolean', value: 'true',
++       description : 'whether to enable the pid cache')
+diff --git a/src/basic/process-util.c b/src/basic/process-util.c
+index 0a4f917cb..4be1eb73e 100644
+--- a/src/basic/process-util.c
++++ b/src/basic/process-util.c
+@@ -1156,6 +1156,7 @@ void reset_cached_pid(void) {
+ extern int __register_atfork(void (*prepare) (void), void (*parent) (void), void (*child) (void), void * __dso_handle);
+ extern void* __dso_handle __attribute__ ((__weak__));
+ 
++#if ENABLE_PIDCACHE
+ pid_t getpid_cached(void) {
+         static bool installed = false;
+         pid_t current_value;
+@@ -1203,6 +1204,11 @@ pid_t getpid_cached(void) {
+                 return current_value;
+         }
+ }
++#else
++pid_t getpid_cached(void) {
++        return raw_getpid();
++}
++#endif
+ 
+ int must_be_root(void) {
+ 
+-- 
+2.16.4
+
diff --git a/pkgs/os-specific/linux/systemd/0011-Include-missing.h-in-uid-range.c.patch b/pkgs/os-specific/linux/systemd/0011-Include-missing.h-in-uid-range.c.patch
new file mode 100644
index 000000000000..9fc5ba161ee7
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0011-Include-missing.h-in-uid-range.c.patch
@@ -0,0 +1,24 @@
+From c511bb87c0b2dfff1f2fd07139ceef40b82187e8 Mon Sep 17 00:00:00 2001
+From: Travis Athougies <iammisc@gmail.com>
+Date: Mon, 22 Oct 2018 20:43:08 -0700
+Subject: [PATCH 11/13] Include missing.h in uid-range.c
+
+---
+ src/shared/uid-range.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/shared/uid-range.c b/src/shared/uid-range.c
+index 434ce6ff4..04640c804 100644
+--- a/src/shared/uid-range.c
++++ b/src/shared/uid-range.c
+@@ -4,6 +4,7 @@
+ #include <stdlib.h>
+ #include <string.h>
+ 
++#include "missing.h"
+ #include "alloc-util.h"
+ #include "macro.h"
+ #include "uid-range.h"
+-- 
+2.16.4
+
diff --git a/pkgs/os-specific/linux/systemd/0012-Fix-mount-setup.patch b/pkgs/os-specific/linux/systemd/0012-Fix-mount-setup.patch
new file mode 100644
index 000000000000..8e0e407b6eaf
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0012-Fix-mount-setup.patch
@@ -0,0 +1,44 @@
+From 7c0e63b6a0f76c596f078115317b853bb6f1f179 Mon Sep 17 00:00:00 2001
+From: Travis Athougies <iammisc@gmail.com>
+Date: Mon, 22 Oct 2018 20:58:09 -0700
+Subject: [PATCH 12/13] Fix mount-setup
+
+---
+ src/basic/missing.h    | 1 +
+ src/core/mount-setup.c | 2 ++
+ 2 files changed, 3 insertions(+)
+
+diff --git a/src/basic/missing.h b/src/basic/missing.h
+index 484e0378d..cbd781c7c 100644
+--- a/src/basic/missing.h
++++ b/src/basic/missing.h
+@@ -599,6 +599,7 @@ struct btrfs_ioctl_quota_ctl_args {
+ #endif
+ 
+ #if ! HAVE_FTW_STOP
++#define FTW_CONTINUE 0
+ #define FTW_STOP 1
+ #define FTW_ACTIONRETVAL 0
+ #endif
+diff --git a/src/core/mount-setup.c b/src/core/mount-setup.c
+index 16880e615..ebcc217ee 100644
+--- a/src/core/mount-setup.c
++++ b/src/core/mount-setup.c
+@@ -359,12 +359,14 @@ static int nftw_cb(
+ 
+         (void) label_fix(fpath, 0);
+ 
++#if HAVE_FTW_STOP
+         /* /run/initramfs is static data and big, no need to
+          * dynamically relabel its contents at boot... */
+         if (_unlikely_(ftwbuf->level == 1 &&
+                       tflag == FTW_D &&
+                       streq(fpath, "/run/initramfs")))
+                 return FTW_SKIP_SUBTREE;
++#endif
+ 
+         return FTW_CONTINUE;
+ };
+-- 
+2.16.4
+
diff --git a/pkgs/os-specific/linux/systemd/0012-Include-missing.h-in-uid-range.c.patch b/pkgs/os-specific/linux/systemd/0012-Include-missing.h-in-uid-range.c.patch
new file mode 100644
index 000000000000..b53bce9af998
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0012-Include-missing.h-in-uid-range.c.patch
@@ -0,0 +1,24 @@
+From e9064dc2b1cd012633814e273f449271b93d97e2 Mon Sep 17 00:00:00 2001
+From: Travis Athougies <iammisc@gmail.com>
+Date: Mon, 22 Oct 2018 20:43:08 -0700
+Subject: [PATCH 12/13] Include missing.h in uid-range.c
+
+---
+ src/shared/uid-range.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/shared/uid-range.c b/src/shared/uid-range.c
+index 434ce6ff4..04640c804 100644
+--- a/src/shared/uid-range.c
++++ b/src/shared/uid-range.c
+@@ -4,6 +4,7 @@
+ #include <stdlib.h>
+ #include <string.h>
+ 
++#include "missing.h"
+ #include "alloc-util.h"
+ #include "macro.h"
+ #include "uid-range.h"
+-- 
+2.16.4
+
diff --git a/pkgs/os-specific/linux/systemd/0013-Fix-mount-setup.patch b/pkgs/os-specific/linux/systemd/0013-Fix-mount-setup.patch
new file mode 100644
index 000000000000..483cb0ac47bf
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0013-Fix-mount-setup.patch
@@ -0,0 +1,44 @@
+From 044dffac6d5e682c043d4ecb096ea48032407c68 Mon Sep 17 00:00:00 2001
+From: Travis Athougies <iammisc@gmail.com>
+Date: Mon, 22 Oct 2018 20:58:09 -0700
+Subject: [PATCH 13/13] Fix mount-setup
+
+---
+ src/basic/missing.h    | 1 +
+ src/core/mount-setup.c | 2 ++
+ 2 files changed, 3 insertions(+)
+
+diff --git a/src/basic/missing.h b/src/basic/missing.h
+index 484e0378d..cbd781c7c 100644
+--- a/src/basic/missing.h
++++ b/src/basic/missing.h
+@@ -599,6 +599,7 @@ struct btrfs_ioctl_quota_ctl_args {
+ #endif
+ 
+ #if ! HAVE_FTW_STOP
++#define FTW_CONTINUE 0
+ #define FTW_STOP 1
+ #define FTW_ACTIONRETVAL 0
+ #endif
+diff --git a/src/core/mount-setup.c b/src/core/mount-setup.c
+index 16880e615..ebcc217ee 100644
+--- a/src/core/mount-setup.c
++++ b/src/core/mount-setup.c
+@@ -359,12 +359,14 @@ static int nftw_cb(
+ 
+         (void) label_fix(fpath, 0);
+ 
++#if HAVE_FTW_STOP
+         /* /run/initramfs is static data and big, no need to
+          * dynamically relabel its contents at boot... */
+         if (_unlikely_(ftwbuf->level == 1 &&
+                       tflag == FTW_D &&
+                       streq(fpath, "/run/initramfs")))
+                 return FTW_SKIP_SUBTREE;
++#endif
+ 
+         return FTW_CONTINUE;
+ };
+-- 
+2.16.4
+
diff --git a/pkgs/os-specific/linux/systemd/0013-add-ULONG_LONG_MAX.patch b/pkgs/os-specific/linux/systemd/0013-add-ULONG_LONG_MAX.patch
new file mode 100644
index 000000000000..4ef10d5c1ca9
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0013-add-ULONG_LONG_MAX.patch
@@ -0,0 +1,27 @@
+From bd6f961347d9f83abf9b34c078babafaec7fb1f8 Mon Sep 17 00:00:00 2001
+From: Travis Athougies <iammisc@gmail.com>
+Date: Mon, 22 Oct 2018 22:19:24 -0700
+Subject: [PATCH 13/13] add ULONG_LONG_MAX
+
+---
+ src/basic/missing.h | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/src/basic/missing.h b/src/basic/missing.h
+index cbd781c7c..0ccb69211 100644
+--- a/src/basic/missing.h
++++ b/src/basic/missing.h
+@@ -1150,6 +1150,10 @@ struct input_mask {
+ #define AUDIT_NLGRP_READLOG 1
+ #endif
+ 
++#ifndef ULONG_LONG_MAX
++#define ULONG_LONG_MAX ((unsigned long long) (((unsigned long long) 0) - 1))
++#endif
++
+ #ifndef CAP_MAC_OVERRIDE
+ #define CAP_MAC_OVERRIDE 32
+ #endif
+-- 
+2.16.4
+
diff --git a/pkgs/os-specific/linux/systemd/0015-hwdb-don-t-use-glibc-specific-qsort_r.patch b/pkgs/os-specific/linux/systemd/0015-hwdb-don-t-use-glibc-specific-qsort_r.patch
new file mode 100644
index 000000000000..710169c98d0d
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0015-hwdb-don-t-use-glibc-specific-qsort_r.patch
@@ -0,0 +1,58 @@
+From 17536339a151c6affd944f7d17c1bc4420e1a427 Mon Sep 17 00:00:00 2001
+From: Khem Raj <raj.khem@gmail.com>
+Date: Fri, 20 Feb 2015 01:10:48 +0000
+Subject: [PATCH 15/31] hwdb: don't use glibc-specific qsort_r
+
+Signed-off-by: Khem Raj <raj.khem@gmail.com>
+---
+ src/hwdb/hwdb.c | 18 +++++++++++-------
+ 1 file changed, 11 insertions(+), 7 deletions(-)
+
+diff --git a/src/hwdb/hwdb.c b/src/hwdb/hwdb.c
+index 446de3a..f844597 100644
+--- a/src/hwdb/hwdb.c
++++ b/src/hwdb/hwdb.c
+@@ -142,13 +142,12 @@ static void trie_free(struct trie *trie) {
+ 
+ DEFINE_TRIVIAL_CLEANUP_FUNC(struct trie*, trie_free);
+ 
+-static int trie_values_cmp(const void *v1, const void *v2, void *arg) {
++static struct trie *trie_node_add_value_trie;
++static int trie_values_cmp(const void *v1, const void *v2) {
+         const struct trie_value_entry *val1 = v1;
+         const struct trie_value_entry *val2 = v2;
+-        struct trie *trie = arg;
+-
+-        return strcmp(trie->strings->buf + val1->key_off,
+-                      trie->strings->buf + val2->key_off);
++        return strcmp(trie_node_add_value_trie->strings->buf + val1->key_off,
++                      trie_node_add_value_trie->strings->buf + val2->key_off);
+ }
+ 
+ static int trie_node_add_value(struct trie *trie, struct trie_node *node,
+@@ -169,7 +168,10 @@ static int trie_node_add_value(struct trie *trie, struct trie_node *node,
+                         .value_off = v,
+                 };
+ 
+-                val = xbsearch_r(&search, node->values, node->values_count, sizeof(struct trie_value_entry), trie_values_cmp, trie);
++                trie_node_add_value_trie = trie;
++                val = bsearch(&search, node->values, node->values_count, sizeof(struct trie_value_entry), trie_values_cmp);
++                trie_node_add_value_trie = NULL;
++
+                 if (val) {
+                         /* replace existing earlier key with new value */
+                         val->value_off = v;
+@@ -186,7 +188,9 @@ static int trie_node_add_value(struct trie *trie, struct trie_node *node,
+         node->values[node->values_count].key_off = k;
+         node->values[node->values_count].value_off = v;
+         node->values_count++;
+-        qsort_r(node->values, node->values_count, sizeof(struct trie_value_entry), trie_values_cmp, trie);
++        trie_node_add_value_trie = trie;
++        qsort(node->values, node->values_count, sizeof(struct trie_value_entry), trie_values_cmp);
++        trie_node_add_value_trie = NULL;
+         return 0;
+ }
+ 
+-- 
+2.5.2
+
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 2d8cbd433699..90aca2ab4543 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -5,13 +5,14 @@
 , linuxHeaders ? stdenv.cc.libc.linuxHeaders
 , iptables, gnu-efi
 , gettext, docbook_xsl, docbook_xml_dtd_42, docbook_xml_dtd_45
-, ninja, meson, python3Packages, glibcLocales
+, ninja, meson, mesonBuilder, python3Packages, glibcLocales
 , patchelf
 , getent
 , buildPackages
 , withSelinux ? false, libselinux
 , withLibseccomp ? lib.any (lib.meta.platformMatch stdenv.hostPlatform) libseccomp.meta.platforms, libseccomp
 , withKexectools ? lib.any (lib.meta.platformMatch stdenv.hostPlatform) kexectools.meta.platforms, kexectools
+, enableHibernate ? true, enableBacklight ? true, enableRFKill ? true, enableKmod ? true, enableUtmp ? true
 }:
 
 let
@@ -30,21 +31,37 @@ in stdenv.mkDerivation rec {
     sha256 = "1xci0491j95vdjgs397n618zii3sgwnvanirkblqqw6bcvcjvir1";
   };
 
+  patches = lib.optional stdenv.hostPlatform.isMusl [
+    ./0001-Add-qsort_r-when-not-available.patch
+    ./0002-Add-comparison_fn_t-check.patch
+    ./0003-Use-getenv-when-secure-versions-are-not-available.patch
+    ./0004-Check-for-printf.h.patch
+    ./0005-Check-for-strndupa.patch
+    ./0006-Don-t-include-gshadow.h-when-disabled.patch
+    ./0007-Don-t-use-GLOB_ALTDIRFUNC.patch
+    ./0008-Check-for-FTW_STOP.patch
+    ./0009-Avoid-name-overlap-with-ethhdr.patch
+    ./0010-Allow-option-to-disable-pid-cache.patch
+    ./0011-Include-missing.h-in-uid-range.c.patch
+    ./0012-Fix-mount-setup.patch
+    ./0013-add-ULONG_LONG_MAX.patch
+  ];
+
   outputs = [ "out" "lib" "man" "dev" ];
 
   nativeBuildInputs =
     [ pkgconfig intltool gperf libxslt gettext docbook_xsl docbook_xml_dtd_42 docbook_xml_dtd_45
       ninja meson
-      coreutils # meson calls date, stat etc.
       glibcLocales
       patchelf getent m4
     ];
   buildInputs =
-    [ linuxHeaders libcap.dev kmod xz pam acl
+    [ linuxHeaders libcap.dev xz pam acl
       /* cryptsetup */ libuuid glib libgcrypt libgpgerror libidn2
-      libmicrohttpd pcre2 ] ++
+      libmicrohttpd pcre2 mesonBuilder ] ++
       stdenv.lib.optional withKexectools kexectools ++
       stdenv.lib.optional withLibseccomp libseccomp ++
+      stdenv.lib.optional enableKmod kmod ++
     [ libffi audit lz4 bzip2 libapparmor
       iptables gnu-efi
       # This is actually native, but we already pull it from buildPackages
@@ -66,7 +83,6 @@ in stdenv.mkDerivation rec {
     "-Dtimesyncd=true"
     "-Dfirstboot=false"
     "-Dlocaled=true"
-    "-Dresolve=true"
     "-Dsplit-usr=false"
     "-Dlibcurl=false"
     "-Dlibidn=false"
@@ -91,7 +107,26 @@ in stdenv.mkDerivation rec {
     "-Dsulogin-path=${utillinux}/bin/sulogin"
     "-Dmount-path=${utillinux}/bin/mount"
     "-Dumount-path=${utillinux}/bin/umount"
-  ];
+  ] ++ stdenv.lib.optionals stdenv.hostPlatform.isMusl [
+          "-Dgshadow=false"
+          "-Didn=false"
+          "-Dpidcache=false" # musl has no pid cache
+          "-Dmyhostname=false" # requires nsswitch
+          "-Dnss-systemd=false" # requires nsswitch
+          "-Dmachined=false" # requires nsswitch
+          "-Dresolve=false" # requires nsswitch
+          "-Dportabled=false"
+          "-Dtmpfiles=false" # requires irregular globbing
+          "-Dtests=false"
+       ]
+    ++ stdenv.lib.optional (!stdenv.hostPlatform.isMusl) [
+          "-Dresolve=true"
+    ]
+    ++ stdenv.lib.optional (!enableHibernate) "-Dhibernate=false"
+    ++ stdenv.lib.optional (!enableBacklight) "-Dbacklight=false"
+    ++ stdenv.lib.optional (!enableRFKill) "-Drfkill=false"
+    ++ stdenv.lib.optional (!enableKmod) "-Dkmod=false"
+    ++ stdenv.lib.optional (!enableUtmp) "-Dutmp=false";
 
   preConfigure = ''
     mesonFlagsArray+=(-Dntp-servers="0.nixos.pool.ntp.org 1.nixos.pool.ntp.org 2.nixos.pool.ntp.org 3.nixos.pool.ntp.org")
@@ -164,10 +199,12 @@ in stdenv.mkDerivation rec {
     # systemd-tmpfiles-setup.service. This interferes with NixOps's
     # send-keys feature (since sshd.service depends indirectly on
     # sysinit.target).
-    mv $out/lib/systemd/system/sysinit.target.wants/systemd-tmpfiles-setup-dev.service $out/lib/systemd/system/multi-user.target.wants/
+    ${stdenv.lib.optionalString (!stdenv.hostPlatform.isMusl) "mv $out/lib/systemd/system/sysinit.target.wants/systemd-tmpfiles-setup-dev.service $out/lib/systemd/system/multi-user.target.wants/"}
 
     mkdir -p $out/example/systemd
-    mv $out/lib/{modules-load.d,binfmt.d,sysctl.d,tmpfiles.d} $out/example
+    mv $out/lib/{binfmt.d,sysctl.d} $out/example
+    ${stdenv.lib.optionalString (!stdenv.hostPlatform.isMusl) "mv $out/lib/tmpfiles.d $out/example"}
+    ${stdenv.lib.optionalString enableKmod "mv $out/lib/modules-load.d $out/example"}
     mv $out/lib/systemd/{system,user} $out/example/systemd
 
     rm -rf $out/etc/systemd/system
diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
index 3b51c6463c6e..0bb0dc070a56 100644
--- a/pkgs/tools/compression/zstd/default.nix
+++ b/pkgs/tools/compression/zstd/default.nix
@@ -18,8 +18,13 @@ stdenv.mkDerivation rec {
 
   makeFlags = [
     "ZSTD_LEGACY_SUPPORT=${if legacySupport then "1" else "0"}"
-  ] ++ stdenv.lib.optional stdenv.targetPlatform.isMusl
-        "CFLAGS=\"-O3 -DBACKTRACES_ENABLE=0\"";
+  ];
+
+  preBuild = stdenv.lib.optionalString stdenv.targetPlatform.isMusl ''
+    makeFlagsArray+=(CFLAGS="-O3 -DBACKTRACES_ENABLE=0")
+  '';
+
+  patches = stdenv.lib.optional stdenv.targetPlatform.isMusl ./zstd-no-backtraces.patch;
 
   checkInputs = [ file ];
   doCheck = true;
diff --git a/pkgs/tools/compression/zstd/zstd-no-backtraces.patch b/pkgs/tools/compression/zstd/zstd-no-backtraces.patch
new file mode 100644
index 000000000000..cd9dcb7e8d14
--- /dev/null
+++ b/pkgs/tools/compression/zstd/zstd-no-backtraces.patch
@@ -0,0 +1,30 @@
+diff -ruN zstd.orig/programs/fileio.c zstd/programs/fileio.c
+--- zstd.orig/programs/fileio.c	2018-10-22 15:48:59.436884842 -0700
++++ zstd/programs/fileio.c	2018-10-22 20:38:53.095521738 -0700
+@@ -37,7 +37,7 @@
+ #include <assert.h>
+ #include <errno.h>      /* errno */
+ #include <signal.h>
+-#ifdef BACKTRACES_ENABLE
++#if BACKTRACES_ENABLE
+ #  include <execinfo.h>   /* backtrace, backtrace_symbols */
+ #endif
+ 
+@@ -167,7 +167,7 @@
+ /*-*********************************************************
+ *  Termination signal trapping (Print debug stack trace)
+ ***********************************************************/
+-#ifdef BACKTRACES_ENABLE
++#if BACKTRACES_ENABLE
+ 
+ #define MAX_STACK_FRAMES    50
+ 
+@@ -208,7 +208,7 @@
+ 
+ void FIO_addAbortHandler()
+ {
+-#ifdef BACKTRACES_ENABLE
++#if BACKTRACES_ENABLE
+     signal(SIGABRT, ABRThandler);
+     signal(SIGFPE, ABRThandler);
+     signal(SIGILL, ABRThandler);
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d62102dfc784..0d8fe398ff68 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1477,6 +1477,7 @@ with pkgs;
   opendune = callPackage ../games/opendune { };
 
   meson = callPackage ../development/tools/build-managers/meson { };
+  mesonBuilder = callPackage ../development/tools/build-managers/meson/builder.nix { };
 
   metabase = callPackage ../servers/metabase { };
 
