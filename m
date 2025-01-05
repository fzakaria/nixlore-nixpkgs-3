From: "lzcunt" <lzcunt@rawr.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] ncurses: Fix build for mlibc
Date: Sun, 05 Jan 2025 09:47:51 +0000
Message-ID: <371092.patch.7ae58fcb7bf9@nixpkgs.nixlore.dev>
In-Reply-To: <371092@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092/commits/7ae58fcb7bf9296bfefd1c5e87c6177bdd3553bd
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ncurses/0001-Add-mlibc-support.patch      | 42 +++++++++++++++++++
 .../development/libraries/ncurses/default.nix |  4 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/libraries/ncurses/0001-Add-mlibc-support.patch

diff --git a/pkgs/development/libraries/ncurses/0001-Add-mlibc-support.patch b/pkgs/development/libraries/ncurses/0001-Add-mlibc-support.patch
new file mode 100644
index 000000000000..77b9c40f4fce
--- /dev/null
+++ b/pkgs/development/libraries/ncurses/0001-Add-mlibc-support.patch
@@ -0,0 +1,42 @@
+From 683a6ef0b9248708affb4dafdf9a62a2f9ec720b Mon Sep 17 00:00:00 2001
+From: no92 <leo@managarm.org>
+Date: Tue, 9 Feb 2021 22:45:04 +0100
+Subject: [PATCH] Add mlibc support
+
+---
+ configure | 6 ++++--
+ 1 file changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/configure b/configure
+index 48ad381..f1d7bd4 100755
+--- a/configure
++++ b/configure
+@@ -7123,7 +7123,7 @@ echo "${ECHO_T}$cf_cv_ldflags_search_paths_first" >&6
+ 		fi
+ 		cf_cv_rm_so_locs=yes
+ 		;;
+-	(linux*|gnu*|k*bsd*-gnu)
++	(linux*|gnu*|k*bsd*-gnu|*mlibc)
+ 		if test "$DFT_LWR_MODEL" = "shared" && test -n "$LD_RPATH_OPT" ; then
+ 			LOCAL_LDFLAGS="${LD_RPATH_OPT}\$(LOCAL_LIBDIR)"
+ 			LOCAL_LDFLAGS2="$LOCAL_LDFLAGS"
+@@ -10785,7 +10785,7 @@ case "$host_os" in
+ 	cf_xopen_source="-D_SGI_SOURCE"
+ 	cf_XOPEN_SOURCE=
+ 	;;
+-(linux*gnu*|uclinux*|gnu*|mint*|k*bsd*-gnu|cygwin|msys|mingw*|linux*uclibc)
++(linux*gnu*|uclinux*|gnu*|mint*|k*bsd*-gnu|cygwin|msys|mingw*|linux*uclibc|*mlibc)
+ 
+ cf_gnu_xopen_source=$cf_XOPEN_SOURCE
+ 
+@@ -10807,6 +10807,8 @@ main (void)
+ 		return 0;
+ 	#elif __NEWLIB__ > 0 && __NEWLIB_MINOR__ >= 0
+ 		return 0;
++	#elif __mlibc__ > 0
++		return 0;
+ 	#else
+ 	#	error not GNU C library
+ 	#endif
+-- 
+2.54.0
diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index e573806e8d2a..fd5bf26abc0b 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -42,6 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
   setOutputFlags = false; # some aren't supported
   separateDebugInfo = false;
 
+  patches = lib.optionals stdenv.hostPlatform.isMlibc [
+    ./0001-Add-mlibc-support.patch
+  ];
+
   postPatch = ''
     sed -i '1i #include <stdbool.h>' include/curses.h.in
   '';
