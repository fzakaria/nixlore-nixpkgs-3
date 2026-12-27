From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] db48: migrate to by-name
Date: Sun, 27 Dec 2026 20:15:08 +0000
Message-ID: <608202.patch.5d726cf73a6d@nixpkgs.nixlore.dev>
In-Reply-To: <608202@nixpkgs.nixlore.dev>
References: <608202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608202/commits/5d726cf73a6d2e73567b491e6a95c93f6fb96feb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../CVE-2017-10140-4.8-cwd-db_config.patch    |  11 +
 pkgs/by-name/db/db48/clang-4.8.patch          | 225 ++++++++++++++++++
 pkgs/by-name/db/db48/darwin-mutexes-4.8.patch |  55 +++++
 pkgs/by-name/db/db48/package.nix              | 126 ++++++++++
 .../db/CVE-2017-10140-4.8-cwd-db_config.patch |  11 -
 pkgs/development/libraries/db/clang-4.8.patch | 225 ------------------
 .../libraries/db/darwin-mutexes-4.8.patch     |  55 -----
 pkgs/development/libraries/db/db-4.8.nix      | 126 ----------
 pkgs/top-level/all-packages.nix               |   1 -
 9 files changed, 417 insertions(+), 418 deletions(-)
 create mode 100644 pkgs/by-name/db/db48/CVE-2017-10140-4.8-cwd-db_config.patch
 create mode 100644 pkgs/by-name/db/db48/clang-4.8.patch
 create mode 100644 pkgs/by-name/db/db48/darwin-mutexes-4.8.patch
 create mode 100644 pkgs/by-name/db/db48/package.nix
 delete mode 100644 pkgs/development/libraries/db/CVE-2017-10140-4.8-cwd-db_config.patch
 delete mode 100644 pkgs/development/libraries/db/clang-4.8.patch
 delete mode 100644 pkgs/development/libraries/db/darwin-mutexes-4.8.patch
 delete mode 100644 pkgs/development/libraries/db/db-4.8.nix

diff --git a/pkgs/by-name/db/db48/CVE-2017-10140-4.8-cwd-db_config.patch b/pkgs/by-name/db/db48/CVE-2017-10140-4.8-cwd-db_config.patch
new file mode 100644
index 000000000000..ed916fcf4d1f
--- /dev/null
+++ b/pkgs/by-name/db/db48/CVE-2017-10140-4.8-cwd-db_config.patch
@@ -0,0 +1,11 @@
+--- a/env/env_open.c.old	2017-06-26 10:32:11.011419981 +0200
++++ b/env/env_open.c	2017-06-26 10:32:46.893721233 +0200
+@@ -473,7 +473,7 @@
+ 	env->db_mode = mode == 0 ? DB_MODE_660 : mode;
+ 
+ 	/* Read the DB_CONFIG file. */
+-	if ((ret = __env_read_db_config(env)) != 0)
++	if (env->db_home != NULL && (ret = __env_read_db_config(env)) != 0)
+ 		return (ret);
+ 
+ 	/*
diff --git a/pkgs/by-name/db/db48/clang-4.8.patch b/pkgs/by-name/db/db48/clang-4.8.patch
new file mode 100644
index 000000000000..bf0de55fc1bf
--- /dev/null
+++ b/pkgs/by-name/db/db48/clang-4.8.patch
@@ -0,0 +1,225 @@
+diff --git a/dbinc/atomic.h b/dbinc/atomic.h
+index 0034dcc..160c8ea 100644
+--- a/dbinc/atomic.h
++++ b/dbinc/atomic.h
+@@ -70,7 +70,7 @@ typedef struct {
+  * These have no memory barriers; the caller must include them when necessary.
+  */
+ #define	atomic_read(p)		((p)->value)
+-#define	atomic_init(p, val)	((p)->value = (val))
++#define	atomic_init_db(p, val)	((p)->value = (val))
+ 
+ #ifdef HAVE_ATOMIC_SUPPORT
+ 
+@@ -144,7 +144,7 @@ typedef LONG volatile *interlocked_val;
+ #define	atomic_inc(env, p)	__atomic_inc(p)
+ #define	atomic_dec(env, p)	__atomic_dec(p)
+ #define	atomic_compare_exchange(env, p, o, n)	\
+-	__atomic_compare_exchange((p), (o), (n))
++	__atomic_compare_exchange_int((p), (o), (n))
+ static inline int __atomic_inc(db_atomic_t *p)
+ {
+ 	int	temp;
+@@ -176,7 +176,7 @@ static inline int __atomic_dec(db_atomic_t *p)
+  * http://gcc.gnu.org/onlinedocs/gcc-4.1.0/gcc/Atomic-Builtins.html
+  * which configure could be changed to use.
+  */
+-static inline int __atomic_compare_exchange(
++static inline int __atomic_compare_exchange_int(
+ 	db_atomic_t *p, atomic_value_t oldval, atomic_value_t newval)
+ {
+ 	atomic_value_t was;
+@@ -206,7 +206,7 @@ static inline int __atomic_compare_exchange(
+ #define	atomic_dec(env, p)	(--(p)->value)
+ #define	atomic_compare_exchange(env, p, oldval, newval)		\
+ 	(DB_ASSERT(env, atomic_read(p) == (oldval)),		\
+-	atomic_init(p, (newval)), 1)
++	atomic_init_db(p, (newval)), 1)
+ #else
+ #define atomic_inc(env, p)	__atomic_inc(env, p)
+ #define atomic_dec(env, p)	__atomic_dec(env, p)
+diff --git a/mp/mp_fget.c b/mp/mp_fget.c
+index 5fdee5a..0b75f57 100644
+--- a/mp/mp_fget.c
++++ b/mp/mp_fget.c
+@@ -617,7 +617,7 @@ alloc:		/* Allocate a new buffer header and data space. */
+ 
+ 		/* Initialize enough so we can call __memp_bhfree. */
+ 		alloc_bhp->flags = 0;
+-		atomic_init(&alloc_bhp->ref, 1);
++		atomic_init_db(&alloc_bhp->ref, 1);
+ #ifdef DIAGNOSTIC
+ 		if ((uintptr_t)alloc_bhp->buf & (sizeof(size_t) - 1)) {
+ 			__db_errx(env,
+@@ -911,7 +911,7 @@ alloc:		/* Allocate a new buffer header and data space. */
+ 			MVCC_MPROTECT(bhp->buf, mfp->stat.st_pagesize,
+ 			    PROT_READ);
+ 
+-		atomic_init(&alloc_bhp->ref, 1);
++		atomic_init_db(&alloc_bhp->ref, 1);
+ 		MUTEX_LOCK(env, alloc_bhp->mtx_buf);
+ 		alloc_bhp->priority = bhp->priority;
+ 		alloc_bhp->pgno = bhp->pgno;
+diff --git a/mp/mp_mvcc.c b/mp/mp_mvcc.c
+index 34467d2..f05aa0c 100644
+--- a/mp/mp_mvcc.c
++++ b/mp/mp_mvcc.c
+@@ -276,7 +276,7 @@ __memp_bh_freeze(dbmp, infop, hp, bhp, need_frozenp)
+ #else
+ 	memcpy(frozen_bhp, bhp, SSZA(BH, buf));
+ #endif
+-	atomic_init(&frozen_bhp->ref, 0);
++	atomic_init_db(&frozen_bhp->ref, 0);
+ 	if (mutex != MUTEX_INVALID)
+ 		frozen_bhp->mtx_buf = mutex;
+ 	else if ((ret = __mutex_alloc(env, MTX_MPOOL_BH,
+@@ -428,7 +428,7 @@ __memp_bh_thaw(dbmp, infop, hp, frozen_bhp, alloc_bhp)
+ #endif
+ 		alloc_bhp->mtx_buf = mutex;
+ 		MUTEX_LOCK(env, alloc_bhp->mtx_buf);
+-		atomic_init(&alloc_bhp->ref, 1);
++		atomic_init_db(&alloc_bhp->ref, 1);
+ 		F_CLR(alloc_bhp, BH_FROZEN);
+ 	}
+ 
+diff --git a/mp/mp_region.c b/mp/mp_region.c
+index e6cece9..ddbe906 100644
+--- a/mp/mp_region.c
++++ b/mp/mp_region.c
+@@ -224,7 +224,7 @@ __memp_init(env, dbmp, reginfo_off, htab_buckets, max_nreg)
+ 			     MTX_MPOOL_FILE_BUCKET, 0, &htab[i].mtx_hash)) != 0)
+ 				return (ret);
+ 			SH_TAILQ_INIT(&htab[i].hash_bucket);
+-			atomic_init(&htab[i].hash_page_dirty, 0);
++			atomic_init_db(&htab[i].hash_page_dirty, 0);
+ 		}
+ 
+ 		/*
+@@ -269,7 +269,7 @@ __memp_init(env, dbmp, reginfo_off, htab_buckets, max_nreg)
+ 		hp->mtx_hash = (mtx_base == MUTEX_INVALID) ? MUTEX_INVALID :
+ 		    mtx_base + i;
+ 		SH_TAILQ_INIT(&hp->hash_bucket);
+-		atomic_init(&hp->hash_page_dirty, 0);
++		atomic_init_db(&hp->hash_page_dirty, 0);
+ #ifdef HAVE_STATISTICS
+ 		hp->hash_io_wait = 0;
+ 		hp->hash_frozen = hp->hash_thawed = hp->hash_frozen_freed = 0;
+diff --git a/mutex/mut_method.c b/mutex/mut_method.c
+index 2588763..5c6d516 100644
+--- a/mutex/mut_method.c
++++ b/mutex/mut_method.c
+@@ -426,7 +426,7 @@ atomic_compare_exchange(env, v, oldval, newval)
+ 	MUTEX_LOCK(env, mtx);
+ 	ret = atomic_read(v) == oldval;
+ 	if (ret)
+-		atomic_init(v, newval);
++		atomic_init_db(v, newval);
+ 	MUTEX_UNLOCK(env, mtx);
+ 
+ 	return (ret);
+diff --git a/mutex/mut_tas.c b/mutex/mut_tas.c
+index f3922e0..e40fcdf 100644
+--- a/mutex/mut_tas.c
++++ b/mutex/mut_tas.c
+@@ -46,7 +46,7 @@ __db_tas_mutex_init(env, mutex, flags)
+ 
+ #ifdef HAVE_SHARED_LATCHES
+ 	if (F_ISSET(mutexp, DB_MUTEX_SHARED))
+-		atomic_init(&mutexp->sharecount, 0);
++		atomic_init_db(&mutexp->sharecount, 0);
+ 	else
+ #endif
+ 	if (MUTEX_INIT(&mutexp->tas)) {
+@@ -486,7 +486,7 @@ __db_tas_mutex_unlock(env, mutex)
+ 			F_CLR(mutexp, DB_MUTEX_LOCKED);
+ 			/* Flush flag update before zeroing count */
+ 			MEMBAR_EXIT();
+-			atomic_init(&mutexp->sharecount, 0);
++			atomic_init_db(&mutexp->sharecount, 0);
+ 		} else {
+ 			DB_ASSERT(env, sharecount > 0);
+ 			MEMBAR_EXIT();
+diff -ur a/dist/aclocal/clock.m4 b/dist/aclocal/clock.m4
+--- a/dist/aclocal/clock.m4	1969-12-31 19:00:01.000000000 -0500
++++ b/dist/aclocal/clock.m4	2023-06-05 19:14:02.007080500 -0400
+@@ -21,6 +21,7 @@
+ AC_CACHE_CHECK([for clock_gettime monotonic clock], db_cv_clock_monotonic, [
+ AC_TRY_RUN([
+ #include <sys/time.h>
++int
+ main() {
+ 	struct timespec t;
+ 	return (clock_gettime(CLOCK_MONOTONIC, &t) != 0);
+diff -ur a/dist/aclocal/mutex.m4 b/dist/aclocal/mutex.m4
+--- a/dist/aclocal/mutex.m4	1969-12-31 19:00:01.000000000 -0500
++++ b/dist/aclocal/mutex.m4	2023-06-05 19:14:47.214158196 -0400
+@@ -3,7 +3,9 @@
+ # POSIX pthreads tests: inter-process safe and intra-process only.
+ AC_DEFUN(AM_PTHREADS_SHARED, [
+ AC_TRY_RUN([
++#include <stdlib.h>
+ #include <pthread.h>
++int
+ main() {
+ 	pthread_cond_t cond;
+ 	pthread_mutex_t mutex;
+@@ -24,6 +26,7 @@ main() {
+ 	pthread_mutexattr_destroy(&mutexattr));
+ }], [db_cv_mutex="$1"],,
+ AC_TRY_LINK([
++#include <stdlib.h>
+ #include <pthread.h>],[
+ 	pthread_cond_t cond;
+ 	pthread_mutex_t mutex;
+@@ -45,7 +48,9 @@ AC_TRY_LINK([
+ ], [db_cv_mutex="$1"]))])
+ AC_DEFUN(AM_PTHREADS_PRIVATE, [
+ AC_TRY_RUN([
++#include <stdlib.h>
+ #include <pthread.h>
++int
+ main() {
+ 	pthread_cond_t cond;
+ 	pthread_mutex_t mutex;
+@@ -64,6 +69,7 @@ main() {
+ 	pthread_mutexattr_destroy(&mutexattr));
+ }], [db_cv_mutex="$1"],,
+ AC_TRY_LINK([
++#include <stdlib.h>
+ #include <pthread.h>],[
+ 	pthread_cond_t cond;
+ 	pthread_mutex_t mutex;
+diff -ur a/dist/aclocal/sequence.m4 b/dist/aclocal/sequence.m4
+--- a/dist/aclocal/sequence.m4	1969-12-31 19:00:01.000000000 -0500
++++ b/dist/aclocal/sequence.m4	2023-06-05 19:14:02.007869956 -0400
+@@ -43,6 +43,9 @@
+ 	# test, which won't test for the appropriate printf format strings.
+ 	if test "$db_cv_build_sequence" = "yes"; then
+ 		AC_TRY_RUN([
++		#include <string.h>
++		#include <stdio.h>
++		int
+ 		main() {
+ 			$db_cv_seq_type l;
+ 			unsigned $db_cv_seq_type u;
+@@ -59,7 +62,9 @@
+ 				return (1);
+ 			return (0);
+ 		}],, [db_cv_build_sequence="no"],
+-		AC_TRY_LINK(,[
++		AC_TRY_LINK([
++			#include <string.h>
++			#include <stdio.h>],[
+ 			$db_cv_seq_type l;
+ 			unsigned $db_cv_seq_type u;
+ 			char buf@<:@100@:>@;
+diff -ur a/dist/RELEASE b/dist/RELEASE
+--- a/dist/RELEASE	1969-12-31 19:00:01.000000000 -0500
++++ b/dist/RELEASE	2023-07-02 17:32:34.703953049 -0400
+@@ -7,5 +7,5 @@
+ 
+ DB_VERSION_UNIQUE_NAME=`printf "_%d%03d" $DB_VERSION_MAJOR $DB_VERSION_MINOR`
+ 
+-DB_RELEASE_DATE=`date "+%B %e, %Y"`
++DB_RELEASE_DATE="April  9, 2010"
+ DB_VERSION_STRING="Berkeley DB $DB_VERSION: ($DB_RELEASE_DATE)"
diff --git a/pkgs/by-name/db/db48/darwin-mutexes-4.8.patch b/pkgs/by-name/db/db48/darwin-mutexes-4.8.patch
new file mode 100644
index 000000000000..09d5b814f161
--- /dev/null
+++ b/pkgs/by-name/db/db48/darwin-mutexes-4.8.patch
@@ -0,0 +1,55 @@
+diff -ur a/dist/aclocal/mutex.m4 b/dist/aclocal/mutex.m4
+--- a/dist/aclocal/mutex.m4	1969-12-31 19:00:01.000000000 -0500
++++ b/dist/aclocal/mutex.m4	2023-06-05 19:14:47.214158196 -0400
+@@ -372,10 +376,11 @@
+ 
+ # _spin_lock_try/_spin_unlock: Apple/Darwin
+ if test "$db_cv_mutex" = no; then
+-AC_TRY_LINK(,[
+-	int x;
+-	_spin_lock_try(&x);
+-	_spin_unlock(&x);
++AC_TRY_LINK([
++#include <os/lock.h>],[
++	os_unfair_lock x = OS_UNFAIR_LOCK_INIT;
++	bool _ = os_unfair_lock_trylock(&x);
++	os_unfair_lock_unlock(&x);
+ ], [db_cv_mutex=Darwin/_spin_lock_try])
+ fi
+ 
+diff -ur a/dbinc/mutex_int.h b/dbinc/mutex_int.h
+--- a/dbinc/mutex_int.h	1969-12-31 19:00:01.000000000 -0500
++++ b/dbinc/mutex_int.h	2023-06-05 19:15:37.510514745 -0400
+@@ -154,14 +154,13 @@
+  * Apple/Darwin library functions.
+  *********************************************************************/
+ #ifdef HAVE_MUTEX_DARWIN_SPIN_LOCK_TRY
+-typedef u_int32_t tsl_t;
++#include <os/lock.h>
++typedef os_unfair_lock tsl_t;
+ 
+ #ifdef LOAD_ACTUAL_MUTEX_CODE
+-extern int _spin_lock_try(tsl_t *);
+-extern void _spin_unlock(tsl_t *);
+-#define	MUTEX_SET(tsl)          _spin_lock_try(tsl)
+-#define	MUTEX_UNSET(tsl)        _spin_unlock(tsl)
+-#define	MUTEX_INIT(tsl)         (MUTEX_UNSET(tsl), 0)
++#define	MUTEX_SET(tsl)          os_unfair_lock_trylock(tsl)
++#define	MUTEX_UNSET(tsl)        os_unfair_lock_unlock(tsl)
++#define	MUTEX_INIT(tsl)         ({ *(tsl) = OS_UNFAIR_LOCK_INIT; tsl; })
+ #endif
+ #endif
+ 
+diff -ur a/dbinc/mutex_int.h b/dbinc/mutex_int.h
+--- a/dbinc_auto/mutex_ext.h	1969-12-31 19:00:01.000000000 -0500
++++ b/dbinc_auto/mutex_ext.h	2023-07-01 22:38:20.749201366 -0400
+@@ -34,6 +34,9 @@
+ #if !defined(HAVE_ATOMIC_SUPPORT) && defined(HAVE_MUTEX_SUPPORT)
+ atomic_value_t __atomic_dec __P((ENV *, db_atomic_t *));
+ #endif
++#if !defined(HAVE_ATOMIC_SUPPORT) && defined(HAVE_MUTEX_SUPPORT)
++int atomic_compare_exchange __P((ENV *, db_atomic_t *, atomic_value_t, atomic_value_t));
++#endif
+ int __db_pthread_mutex_init __P((ENV *, db_mutex_t, u_int32_t));
+ int __db_pthread_mutex_lock __P((ENV *, db_mutex_t));
+ #if defined(HAVE_SHARED_LATCHES)
diff --git a/pkgs/by-name/db/db48/package.nix b/pkgs/by-name/db/db48/package.nix
new file mode 100644
index 000000000000..c4823c5fd4c6
--- /dev/null
+++ b/pkgs/by-name/db/db48/package.nix
@@ -0,0 +1,126 @@
+{
+  lib,
+  stdenv,
+  fetchpatch,
+  fetchurl,
+  autoreconfHook,
+  autoconf269,
+  compat185 ? true,
+  dbmSupport ? false,
+  cxxSupport ? true,
+}:
+
+let
+  extraPatches = [
+    ./clang-4.8.patch
+    ./CVE-2017-10140-4.8-cwd-db_config.patch
+    ./darwin-mutexes-4.8.patch
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "db";
+  version = "4.8.30";
+
+  src = fetchurl {
+    url = "https://download.oracle.com/berkeley-db/db-${finalAttrs.version}.tar.gz";
+    sha256 = "0ampbl2f0hb1nix195kz1syrqqxpmvnvnfvphambj7xjrl3iljg0";
+  };
+
+  # autoreconfHook: the provided configure script features `main` returning implicit `int`,
+  # which causes configure checks to work incorrectly with clang 16.
+  nativeBuildInputs = lib.optionals stdenv.cc.isClang [ autoconf269 ] ++ [ autoreconfHook ];
+
+  strictDeps = true;
+
+  patches = [
+    (fetchpatch {
+      name = "gcc15.patch";
+      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/sys-libs/db/files/db-4.8.30-tls-configure.patch?id=1ae36006c79ef705252f5f7009e79f6add7dc353";
+      hash = "sha256-OzQL+kgXtcvhvyleDLuH1abhY4Shb/9IXx4ZkeFbHOA=";
+    })
+  ]
+  ++ extraPatches;
+
+  outputs = [
+    "bin"
+    "out"
+    "dev"
+  ];
+
+  # Required when regenerated the configure script to make sure the vendored macros are found.
+  autoreconfFlags = [
+    "-fi"
+    "-Iaclocal"
+    "-Iaclocal_java"
+  ];
+
+  preAutoreconf = ''
+    pushd dist
+    # Upstream’s `dist/s_config` cats everything into `aclocal.m4`, but that doesn’t work with
+    # autoreconfHook, so cat `config.m4` to another file. Otherwise, it won’t be found by `aclocal`.
+    cat aclocal/config.m4 >> aclocal/options.m4
+  '';
+
+  # This isn’t pretty. The version information is kept separate from the configure script.
+  # After the configure script is regenerated, the version information has to be replaced with the
+  # contents of `dist/RELEASE`.
+  postAutoreconf = ''
+    (
+      declare -a vars=(
+        "DB_VERSION_FAMILY"
+        "DB_VERSION_RELEASE"
+        "DB_VERSION_MAJOR"
+        "DB_VERSION_MINOR"
+        "DB_VERSION_PATCH"
+        "DB_VERSION_STRING"
+        "DB_VERSION_FULL_STRING"
+        "DB_VERSION_UNIQUE_NAME"
+        "DB_VERSION"
+      )
+      source RELEASE
+      for var in "''${vars[@]}"; do
+        sed -e "s/__EDIT_''${var}__/''${!var}/g" -i configure
+      done
+    )
+    popd
+  '';
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=incompatible-pointer-types"
+  ];
+
+  configureFlags = [
+    (if cxxSupport then "--enable-cxx" else "--disable-cxx")
+    (if compat185 then "--enable-compat185" else "--disable-compat185")
+  ]
+  ++ lib.optional dbmSupport "--enable-dbm"
+  ++ lib.optional stdenv.hostPlatform.isFreeBSD "--with-pic";
+
+  preConfigure = ''
+    cd build_unix
+    configureScript=../dist/configure
+  '';
+
+  postInstall = ''
+    rm -rf $out/docs
+  '';
+
+  enableParallelBuilding = true;
+
+  doCheck = false;
+
+  checkPhase = ''
+    make examples_c examples_cxx
+  '';
+
+  hardeningDisable = [ "format" ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://www.oracle.com/database/technologies/related/berkeleydb.html";
+    description = "Berkeley DB";
+    license = lib.licenses.sleepycat;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/db/CVE-2017-10140-4.8-cwd-db_config.patch b/pkgs/development/libraries/db/CVE-2017-10140-4.8-cwd-db_config.patch
deleted file mode 100644
index ed916fcf4d1f..000000000000
--- a/pkgs/development/libraries/db/CVE-2017-10140-4.8-cwd-db_config.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/env/env_open.c.old	2017-06-26 10:32:11.011419981 +0200
-+++ b/env/env_open.c	2017-06-26 10:32:46.893721233 +0200
-@@ -473,7 +473,7 @@
- 	env->db_mode = mode == 0 ? DB_MODE_660 : mode;
- 
- 	/* Read the DB_CONFIG file. */
--	if ((ret = __env_read_db_config(env)) != 0)
-+	if (env->db_home != NULL && (ret = __env_read_db_config(env)) != 0)
- 		return (ret);
- 
- 	/*
diff --git a/pkgs/development/libraries/db/clang-4.8.patch b/pkgs/development/libraries/db/clang-4.8.patch
deleted file mode 100644
index bf0de55fc1bf..000000000000
--- a/pkgs/development/libraries/db/clang-4.8.patch
+++ /dev/null
@@ -1,225 +0,0 @@
-diff --git a/dbinc/atomic.h b/dbinc/atomic.h
-index 0034dcc..160c8ea 100644
---- a/dbinc/atomic.h
-+++ b/dbinc/atomic.h
-@@ -70,7 +70,7 @@ typedef struct {
-  * These have no memory barriers; the caller must include them when necessary.
-  */
- #define	atomic_read(p)		((p)->value)
--#define	atomic_init(p, val)	((p)->value = (val))
-+#define	atomic_init_db(p, val)	((p)->value = (val))
- 
- #ifdef HAVE_ATOMIC_SUPPORT
- 
-@@ -144,7 +144,7 @@ typedef LONG volatile *interlocked_val;
- #define	atomic_inc(env, p)	__atomic_inc(p)
- #define	atomic_dec(env, p)	__atomic_dec(p)
- #define	atomic_compare_exchange(env, p, o, n)	\
--	__atomic_compare_exchange((p), (o), (n))
-+	__atomic_compare_exchange_int((p), (o), (n))
- static inline int __atomic_inc(db_atomic_t *p)
- {
- 	int	temp;
-@@ -176,7 +176,7 @@ static inline int __atomic_dec(db_atomic_t *p)
-  * http://gcc.gnu.org/onlinedocs/gcc-4.1.0/gcc/Atomic-Builtins.html
-  * which configure could be changed to use.
-  */
--static inline int __atomic_compare_exchange(
-+static inline int __atomic_compare_exchange_int(
- 	db_atomic_t *p, atomic_value_t oldval, atomic_value_t newval)
- {
- 	atomic_value_t was;
-@@ -206,7 +206,7 @@ static inline int __atomic_compare_exchange(
- #define	atomic_dec(env, p)	(--(p)->value)
- #define	atomic_compare_exchange(env, p, oldval, newval)		\
- 	(DB_ASSERT(env, atomic_read(p) == (oldval)),		\
--	atomic_init(p, (newval)), 1)
-+	atomic_init_db(p, (newval)), 1)
- #else
- #define atomic_inc(env, p)	__atomic_inc(env, p)
- #define atomic_dec(env, p)	__atomic_dec(env, p)
-diff --git a/mp/mp_fget.c b/mp/mp_fget.c
-index 5fdee5a..0b75f57 100644
---- a/mp/mp_fget.c
-+++ b/mp/mp_fget.c
-@@ -617,7 +617,7 @@ alloc:		/* Allocate a new buffer header and data space. */
- 
- 		/* Initialize enough so we can call __memp_bhfree. */
- 		alloc_bhp->flags = 0;
--		atomic_init(&alloc_bhp->ref, 1);
-+		atomic_init_db(&alloc_bhp->ref, 1);
- #ifdef DIAGNOSTIC
- 		if ((uintptr_t)alloc_bhp->buf & (sizeof(size_t) - 1)) {
- 			__db_errx(env,
-@@ -911,7 +911,7 @@ alloc:		/* Allocate a new buffer header and data space. */
- 			MVCC_MPROTECT(bhp->buf, mfp->stat.st_pagesize,
- 			    PROT_READ);
- 
--		atomic_init(&alloc_bhp->ref, 1);
-+		atomic_init_db(&alloc_bhp->ref, 1);
- 		MUTEX_LOCK(env, alloc_bhp->mtx_buf);
- 		alloc_bhp->priority = bhp->priority;
- 		alloc_bhp->pgno = bhp->pgno;
-diff --git a/mp/mp_mvcc.c b/mp/mp_mvcc.c
-index 34467d2..f05aa0c 100644
---- a/mp/mp_mvcc.c
-+++ b/mp/mp_mvcc.c
-@@ -276,7 +276,7 @@ __memp_bh_freeze(dbmp, infop, hp, bhp, need_frozenp)
- #else
- 	memcpy(frozen_bhp, bhp, SSZA(BH, buf));
- #endif
--	atomic_init(&frozen_bhp->ref, 0);
-+	atomic_init_db(&frozen_bhp->ref, 0);
- 	if (mutex != MUTEX_INVALID)
- 		frozen_bhp->mtx_buf = mutex;
- 	else if ((ret = __mutex_alloc(env, MTX_MPOOL_BH,
-@@ -428,7 +428,7 @@ __memp_bh_thaw(dbmp, infop, hp, frozen_bhp, alloc_bhp)
- #endif
- 		alloc_bhp->mtx_buf = mutex;
- 		MUTEX_LOCK(env, alloc_bhp->mtx_buf);
--		atomic_init(&alloc_bhp->ref, 1);
-+		atomic_init_db(&alloc_bhp->ref, 1);
- 		F_CLR(alloc_bhp, BH_FROZEN);
- 	}
- 
-diff --git a/mp/mp_region.c b/mp/mp_region.c
-index e6cece9..ddbe906 100644
---- a/mp/mp_region.c
-+++ b/mp/mp_region.c
-@@ -224,7 +224,7 @@ __memp_init(env, dbmp, reginfo_off, htab_buckets, max_nreg)
- 			     MTX_MPOOL_FILE_BUCKET, 0, &htab[i].mtx_hash)) != 0)
- 				return (ret);
- 			SH_TAILQ_INIT(&htab[i].hash_bucket);
--			atomic_init(&htab[i].hash_page_dirty, 0);
-+			atomic_init_db(&htab[i].hash_page_dirty, 0);
- 		}
- 
- 		/*
-@@ -269,7 +269,7 @@ __memp_init(env, dbmp, reginfo_off, htab_buckets, max_nreg)
- 		hp->mtx_hash = (mtx_base == MUTEX_INVALID) ? MUTEX_INVALID :
- 		    mtx_base + i;
- 		SH_TAILQ_INIT(&hp->hash_bucket);
--		atomic_init(&hp->hash_page_dirty, 0);
-+		atomic_init_db(&hp->hash_page_dirty, 0);
- #ifdef HAVE_STATISTICS
- 		hp->hash_io_wait = 0;
- 		hp->hash_frozen = hp->hash_thawed = hp->hash_frozen_freed = 0;
-diff --git a/mutex/mut_method.c b/mutex/mut_method.c
-index 2588763..5c6d516 100644
---- a/mutex/mut_method.c
-+++ b/mutex/mut_method.c
-@@ -426,7 +426,7 @@ atomic_compare_exchange(env, v, oldval, newval)
- 	MUTEX_LOCK(env, mtx);
- 	ret = atomic_read(v) == oldval;
- 	if (ret)
--		atomic_init(v, newval);
-+		atomic_init_db(v, newval);
- 	MUTEX_UNLOCK(env, mtx);
- 
- 	return (ret);
-diff --git a/mutex/mut_tas.c b/mutex/mut_tas.c
-index f3922e0..e40fcdf 100644
---- a/mutex/mut_tas.c
-+++ b/mutex/mut_tas.c
-@@ -46,7 +46,7 @@ __db_tas_mutex_init(env, mutex, flags)
- 
- #ifdef HAVE_SHARED_LATCHES
- 	if (F_ISSET(mutexp, DB_MUTEX_SHARED))
--		atomic_init(&mutexp->sharecount, 0);
-+		atomic_init_db(&mutexp->sharecount, 0);
- 	else
- #endif
- 	if (MUTEX_INIT(&mutexp->tas)) {
-@@ -486,7 +486,7 @@ __db_tas_mutex_unlock(env, mutex)
- 			F_CLR(mutexp, DB_MUTEX_LOCKED);
- 			/* Flush flag update before zeroing count */
- 			MEMBAR_EXIT();
--			atomic_init(&mutexp->sharecount, 0);
-+			atomic_init_db(&mutexp->sharecount, 0);
- 		} else {
- 			DB_ASSERT(env, sharecount > 0);
- 			MEMBAR_EXIT();
-diff -ur a/dist/aclocal/clock.m4 b/dist/aclocal/clock.m4
---- a/dist/aclocal/clock.m4	1969-12-31 19:00:01.000000000 -0500
-+++ b/dist/aclocal/clock.m4	2023-06-05 19:14:02.007080500 -0400
-@@ -21,6 +21,7 @@
- AC_CACHE_CHECK([for clock_gettime monotonic clock], db_cv_clock_monotonic, [
- AC_TRY_RUN([
- #include <sys/time.h>
-+int
- main() {
- 	struct timespec t;
- 	return (clock_gettime(CLOCK_MONOTONIC, &t) != 0);
-diff -ur a/dist/aclocal/mutex.m4 b/dist/aclocal/mutex.m4
---- a/dist/aclocal/mutex.m4	1969-12-31 19:00:01.000000000 -0500
-+++ b/dist/aclocal/mutex.m4	2023-06-05 19:14:47.214158196 -0400
-@@ -3,7 +3,9 @@
- # POSIX pthreads tests: inter-process safe and intra-process only.
- AC_DEFUN(AM_PTHREADS_SHARED, [
- AC_TRY_RUN([
-+#include <stdlib.h>
- #include <pthread.h>
-+int
- main() {
- 	pthread_cond_t cond;
- 	pthread_mutex_t mutex;
-@@ -24,6 +26,7 @@ main() {
- 	pthread_mutexattr_destroy(&mutexattr));
- }], [db_cv_mutex="$1"],,
- AC_TRY_LINK([
-+#include <stdlib.h>
- #include <pthread.h>],[
- 	pthread_cond_t cond;
- 	pthread_mutex_t mutex;
-@@ -45,7 +48,9 @@ AC_TRY_LINK([
- ], [db_cv_mutex="$1"]))])
- AC_DEFUN(AM_PTHREADS_PRIVATE, [
- AC_TRY_RUN([
-+#include <stdlib.h>
- #include <pthread.h>
-+int
- main() {
- 	pthread_cond_t cond;
- 	pthread_mutex_t mutex;
-@@ -64,6 +69,7 @@ main() {
- 	pthread_mutexattr_destroy(&mutexattr));
- }], [db_cv_mutex="$1"],,
- AC_TRY_LINK([
-+#include <stdlib.h>
- #include <pthread.h>],[
- 	pthread_cond_t cond;
- 	pthread_mutex_t mutex;
-diff -ur a/dist/aclocal/sequence.m4 b/dist/aclocal/sequence.m4
---- a/dist/aclocal/sequence.m4	1969-12-31 19:00:01.000000000 -0500
-+++ b/dist/aclocal/sequence.m4	2023-06-05 19:14:02.007869956 -0400
-@@ -43,6 +43,9 @@
- 	# test, which won't test for the appropriate printf format strings.
- 	if test "$db_cv_build_sequence" = "yes"; then
- 		AC_TRY_RUN([
-+		#include <string.h>
-+		#include <stdio.h>
-+		int
- 		main() {
- 			$db_cv_seq_type l;
- 			unsigned $db_cv_seq_type u;
-@@ -59,7 +62,9 @@
- 				return (1);
- 			return (0);
- 		}],, [db_cv_build_sequence="no"],
--		AC_TRY_LINK(,[
-+		AC_TRY_LINK([
-+			#include <string.h>
-+			#include <stdio.h>],[
- 			$db_cv_seq_type l;
- 			unsigned $db_cv_seq_type u;
- 			char buf@<:@100@:>@;
-diff -ur a/dist/RELEASE b/dist/RELEASE
---- a/dist/RELEASE	1969-12-31 19:00:01.000000000 -0500
-+++ b/dist/RELEASE	2023-07-02 17:32:34.703953049 -0400
-@@ -7,5 +7,5 @@
- 
- DB_VERSION_UNIQUE_NAME=`printf "_%d%03d" $DB_VERSION_MAJOR $DB_VERSION_MINOR`
- 
--DB_RELEASE_DATE=`date "+%B %e, %Y"`
-+DB_RELEASE_DATE="April  9, 2010"
- DB_VERSION_STRING="Berkeley DB $DB_VERSION: ($DB_RELEASE_DATE)"
diff --git a/pkgs/development/libraries/db/darwin-mutexes-4.8.patch b/pkgs/development/libraries/db/darwin-mutexes-4.8.patch
deleted file mode 100644
index 09d5b814f161..000000000000
--- a/pkgs/development/libraries/db/darwin-mutexes-4.8.patch
+++ /dev/null
@@ -1,55 +0,0 @@
-diff -ur a/dist/aclocal/mutex.m4 b/dist/aclocal/mutex.m4
---- a/dist/aclocal/mutex.m4	1969-12-31 19:00:01.000000000 -0500
-+++ b/dist/aclocal/mutex.m4	2023-06-05 19:14:47.214158196 -0400
-@@ -372,10 +376,11 @@
- 
- # _spin_lock_try/_spin_unlock: Apple/Darwin
- if test "$db_cv_mutex" = no; then
--AC_TRY_LINK(,[
--	int x;
--	_spin_lock_try(&x);
--	_spin_unlock(&x);
-+AC_TRY_LINK([
-+#include <os/lock.h>],[
-+	os_unfair_lock x = OS_UNFAIR_LOCK_INIT;
-+	bool _ = os_unfair_lock_trylock(&x);
-+	os_unfair_lock_unlock(&x);
- ], [db_cv_mutex=Darwin/_spin_lock_try])
- fi
- 
-diff -ur a/dbinc/mutex_int.h b/dbinc/mutex_int.h
---- a/dbinc/mutex_int.h	1969-12-31 19:00:01.000000000 -0500
-+++ b/dbinc/mutex_int.h	2023-06-05 19:15:37.510514745 -0400
-@@ -154,14 +154,13 @@
-  * Apple/Darwin library functions.
-  *********************************************************************/
- #ifdef HAVE_MUTEX_DARWIN_SPIN_LOCK_TRY
--typedef u_int32_t tsl_t;
-+#include <os/lock.h>
-+typedef os_unfair_lock tsl_t;
- 
- #ifdef LOAD_ACTUAL_MUTEX_CODE
--extern int _spin_lock_try(tsl_t *);
--extern void _spin_unlock(tsl_t *);
--#define	MUTEX_SET(tsl)          _spin_lock_try(tsl)
--#define	MUTEX_UNSET(tsl)        _spin_unlock(tsl)
--#define	MUTEX_INIT(tsl)         (MUTEX_UNSET(tsl), 0)
-+#define	MUTEX_SET(tsl)          os_unfair_lock_trylock(tsl)
-+#define	MUTEX_UNSET(tsl)        os_unfair_lock_unlock(tsl)
-+#define	MUTEX_INIT(tsl)         ({ *(tsl) = OS_UNFAIR_LOCK_INIT; tsl; })
- #endif
- #endif
- 
-diff -ur a/dbinc/mutex_int.h b/dbinc/mutex_int.h
---- a/dbinc_auto/mutex_ext.h	1969-12-31 19:00:01.000000000 -0500
-+++ b/dbinc_auto/mutex_ext.h	2023-07-01 22:38:20.749201366 -0400
-@@ -34,6 +34,9 @@
- #if !defined(HAVE_ATOMIC_SUPPORT) && defined(HAVE_MUTEX_SUPPORT)
- atomic_value_t __atomic_dec __P((ENV *, db_atomic_t *));
- #endif
-+#if !defined(HAVE_ATOMIC_SUPPORT) && defined(HAVE_MUTEX_SUPPORT)
-+int atomic_compare_exchange __P((ENV *, db_atomic_t *, atomic_value_t, atomic_value_t));
-+#endif
- int __db_pthread_mutex_init __P((ENV *, db_mutex_t, u_int32_t));
- int __db_pthread_mutex_lock __P((ENV *, db_mutex_t));
- #if defined(HAVE_SHARED_LATCHES)
diff --git a/pkgs/development/libraries/db/db-4.8.nix b/pkgs/development/libraries/db/db-4.8.nix
deleted file mode 100644
index c4823c5fd4c6..000000000000
--- a/pkgs/development/libraries/db/db-4.8.nix
+++ /dev/null
@@ -1,126 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchpatch,
-  fetchurl,
-  autoreconfHook,
-  autoconf269,
-  compat185 ? true,
-  dbmSupport ? false,
-  cxxSupport ? true,
-}:
-
-let
-  extraPatches = [
-    ./clang-4.8.patch
-    ./CVE-2017-10140-4.8-cwd-db_config.patch
-    ./darwin-mutexes-4.8.patch
-  ];
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "db";
-  version = "4.8.30";
-
-  src = fetchurl {
-    url = "https://download.oracle.com/berkeley-db/db-${finalAttrs.version}.tar.gz";
-    sha256 = "0ampbl2f0hb1nix195kz1syrqqxpmvnvnfvphambj7xjrl3iljg0";
-  };
-
-  # autoreconfHook: the provided configure script features `main` returning implicit `int`,
-  # which causes configure checks to work incorrectly with clang 16.
-  nativeBuildInputs = lib.optionals stdenv.cc.isClang [ autoconf269 ] ++ [ autoreconfHook ];
-
-  strictDeps = true;
-
-  patches = [
-    (fetchpatch {
-      name = "gcc15.patch";
-      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/sys-libs/db/files/db-4.8.30-tls-configure.patch?id=1ae36006c79ef705252f5f7009e79f6add7dc353";
-      hash = "sha256-OzQL+kgXtcvhvyleDLuH1abhY4Shb/9IXx4ZkeFbHOA=";
-    })
-  ]
-  ++ extraPatches;
-
-  outputs = [
-    "bin"
-    "out"
-    "dev"
-  ];
-
-  # Required when regenerated the configure script to make sure the vendored macros are found.
-  autoreconfFlags = [
-    "-fi"
-    "-Iaclocal"
-    "-Iaclocal_java"
-  ];
-
-  preAutoreconf = ''
-    pushd dist
-    # Upstream’s `dist/s_config` cats everything into `aclocal.m4`, but that doesn’t work with
-    # autoreconfHook, so cat `config.m4` to another file. Otherwise, it won’t be found by `aclocal`.
-    cat aclocal/config.m4 >> aclocal/options.m4
-  '';
-
-  # This isn’t pretty. The version information is kept separate from the configure script.
-  # After the configure script is regenerated, the version information has to be replaced with the
-  # contents of `dist/RELEASE`.
-  postAutoreconf = ''
-    (
-      declare -a vars=(
-        "DB_VERSION_FAMILY"
-        "DB_VERSION_RELEASE"
-        "DB_VERSION_MAJOR"
-        "DB_VERSION_MINOR"
-        "DB_VERSION_PATCH"
-        "DB_VERSION_STRING"
-        "DB_VERSION_FULL_STRING"
-        "DB_VERSION_UNIQUE_NAME"
-        "DB_VERSION"
-      )
-      source RELEASE
-      for var in "''${vars[@]}"; do
-        sed -e "s/__EDIT_''${var}__/''${!var}/g" -i configure
-      done
-    )
-    popd
-  '';
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=incompatible-pointer-types"
-  ];
-
-  configureFlags = [
-    (if cxxSupport then "--enable-cxx" else "--disable-cxx")
-    (if compat185 then "--enable-compat185" else "--disable-compat185")
-  ]
-  ++ lib.optional dbmSupport "--enable-dbm"
-  ++ lib.optional stdenv.hostPlatform.isFreeBSD "--with-pic";
-
-  preConfigure = ''
-    cd build_unix
-    configureScript=../dist/configure
-  '';
-
-  postInstall = ''
-    rm -rf $out/docs
-  '';
-
-  enableParallelBuilding = true;
-
-  doCheck = false;
-
-  checkPhase = ''
-    make examples_c examples_cxx
-  '';
-
-  hardeningDisable = [ "format" ];
-
-  __structuredAttrs = true;
-
-  meta = {
-    homepage = "https://www.oracle.com/database/technologies/related/berkeleydb.html";
-    description = "Berkeley DB";
-    license = lib.licenses.sleepycat;
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3904b9c28fa0..047d69421295 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4926,7 +4926,6 @@ with pkgs;
   # bsd-like license
   db = db5;
   db4 = db48;
-  db48 = callPackage ../development/libraries/db/db-4.8.nix { };
   db5 = db53;
   db53 = callPackage ../development/libraries/db/db-5.3.nix { };
   db6 = db60;
