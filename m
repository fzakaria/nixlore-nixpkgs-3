From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] db62: migrate to by-name
Date: Sun, 27 Dec 2026 20:15:14 +0000
Message-ID: <608202.patch.fafec5c3d940@nixpkgs.nixlore.dev>
In-Reply-To: <608202@nixpkgs.nixlore.dev>
References: <608202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608202/commits/fafec5c3d940f5e71d3a092c6536630492a110c3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../db62/CVE-2017-10140-cwd-db_config.patch   |  11 ++
 pkgs/by-name/db/db62/clang-6.0.patch          | 123 +++++++++++++++++
 pkgs/by-name/db/db62/darwin-mutexes.patch     |  42 ++++++
 pkgs/by-name/db/db62/package.nix              | 124 ++++++++++++++++++
 .../db/CVE-2017-10140-cwd-db_config.patch     |  11 --
 pkgs/development/libraries/db/clang-6.0.patch | 123 -----------------
 .../libraries/db/darwin-mutexes.patch         |  42 ------
 pkgs/development/libraries/db/db-6.2.nix      | 124 ------------------
 pkgs/top-level/all-packages.nix               |   1 -
 9 files changed, 300 insertions(+), 301 deletions(-)
 create mode 100644 pkgs/by-name/db/db62/CVE-2017-10140-cwd-db_config.patch
 create mode 100644 pkgs/by-name/db/db62/clang-6.0.patch
 create mode 100644 pkgs/by-name/db/db62/darwin-mutexes.patch
 create mode 100644 pkgs/by-name/db/db62/package.nix
 delete mode 100644 pkgs/development/libraries/db/CVE-2017-10140-cwd-db_config.patch
 delete mode 100644 pkgs/development/libraries/db/clang-6.0.patch
 delete mode 100644 pkgs/development/libraries/db/darwin-mutexes.patch
 delete mode 100644 pkgs/development/libraries/db/db-6.2.nix

diff --git a/pkgs/by-name/db/db62/CVE-2017-10140-cwd-db_config.patch b/pkgs/by-name/db/db62/CVE-2017-10140-cwd-db_config.patch
new file mode 100644
index 000000000000..652e962bbe18
--- /dev/null
+++ b/pkgs/by-name/db/db62/CVE-2017-10140-cwd-db_config.patch
@@ -0,0 +1,11 @@
+--- db-5.3.28/src/env/env_open.c.old	2017-06-26 10:32:11.011419981 +0200
++++ db-5.3.28/src/env/env_open.c	2017-06-26 10:32:46.893721233 +0200
+@@ -473,7 +473,7 @@
+ 	env->db_mode = mode == 0 ? DB_MODE_660 : mode;
+ 
+ 	/* Read the DB_CONFIG file. */
+-	if ((ret = __env_read_db_config(env)) != 0)
++	if (env->db_home != NULL && (ret = __env_read_db_config(env)) != 0)
+ 		return (ret);
+ 
+ 	/*
diff --git a/pkgs/by-name/db/db62/clang-6.0.patch b/pkgs/by-name/db/db62/clang-6.0.patch
new file mode 100644
index 000000000000..a411e60dc39b
--- /dev/null
+++ b/pkgs/by-name/db/db62/clang-6.0.patch
@@ -0,0 +1,123 @@
+diff --git a/src/dbinc/atomic.h b/src/dbinc/atomic.h
+index e4420aa..4799b5f 100644
+--- a/src/dbinc/atomic.h
++++ b/src/dbinc/atomic.h
+@@ -70,7 +70,7 @@ typedef struct {
+  * These have no memory barriers; the caller must include them when necessary.
+  */
+ #define	atomic_read(p)		((p)->value)
+-#define	atomic_init(p, val)	((p)->value = (val))
++#define	atomic_init_db(p, val)	((p)->value = (val))
+ 
+ #ifdef HAVE_ATOMIC_SUPPORT
+ 
+@@ -225,7 +225,7 @@ static inline int __atomic_compare_exchange_int(
+ #define	atomic_dec(env, p)	(--(p)->value)
+ #define	atomic_compare_exchange(env, p, oldval, newval)		\
+ 	(DB_ASSERT(env, atomic_read(p) == (oldval)),		\
+-	atomic_init(p, (newval)), 1)
++	atomic_init_db(p, (newval)), 1)
+ #else
+ #define	atomic_inc(env, p)	__atomic_inc_int(env, p)
+ #define	atomic_dec(env, p)	__atomic_dec_int(env, p)
+diff --git a/src/mp/mp_fget.c b/src/mp/mp_fget.c
+index 59fe9fe..fa4ced7 100644
+--- a/src/mp/mp_fget.c
++++ b/src/mp/mp_fget.c
+@@ -654,7 +654,7 @@ alloc:		/* Allocate a new buffer header and data space. */
+ 
+ 		/* Initialize enough so we can call __memp_bhfree. */
+ 		alloc_bhp->flags = 0;
+-		atomic_init(&alloc_bhp->ref, 1);
++		atomic_init_db(&alloc_bhp->ref, 1);
+ #ifdef DIAGNOSTIC
+ 		if ((uintptr_t)alloc_bhp->buf & (sizeof(size_t) - 1)) {
+ 			__db_errx(env, DB_STR("3025",
+@@ -969,7 +969,7 @@ alloc:		/* Allocate a new buffer header and data space. */
+ 			MVCC_MPROTECT(bhp->buf, mfp->pagesize,
+ 			    PROT_READ);
+ 
+-		atomic_init(&alloc_bhp->ref, 1);
++		atomic_init_db(&alloc_bhp->ref, 1);
+ 		MUTEX_LOCK(env, alloc_bhp->mtx_buf);
+ 		alloc_bhp->priority = bhp->priority;
+ 		alloc_bhp->pgno = bhp->pgno;
+diff --git a/src/mp/mp_mvcc.c b/src/mp/mp_mvcc.c
+index 83c4d72..0a47202 100644
+--- a/src/mp/mp_mvcc.c
++++ b/src/mp/mp_mvcc.c
+@@ -281,7 +281,7 @@ __memp_bh_freeze(dbmp, infop, hp, bhp, need_frozenp)
+ #else
+ 	memcpy(frozen_bhp, bhp, SSZA(BH, buf));
+ #endif
+-	atomic_init(&frozen_bhp->ref, 0);
++	atomic_init_db(&frozen_bhp->ref, 0);
+ 	if (mutex != MUTEX_INVALID)
+ 		frozen_bhp->mtx_buf = mutex;
+ 	else if ((ret = __mutex_alloc(env, MTX_MPOOL_BH,
+@@ -440,7 +440,7 @@ __memp_bh_thaw(dbmp, infop, hp, frozen_bhp, alloc_bhp)
+ #endif
+ 		alloc_bhp->mtx_buf = mutex;
+ 		MUTEX_LOCK(env, alloc_bhp->mtx_buf);
+-		atomic_init(&alloc_bhp->ref, 1);
++		atomic_init_db(&alloc_bhp->ref, 1);
+ 		F_CLR(alloc_bhp, BH_FROZEN);
+ 	}
+ 
+diff --git a/src/mp/mp_region.c b/src/mp/mp_region.c
+index 4d95e4f..e97459c 100644
+--- a/src/mp/mp_region.c
++++ b/src/mp/mp_region.c
+@@ -278,7 +278,7 @@ __memp_init(env, dbmp, reginfo_off, htab_buckets, max_nreg)
+ 			     MTX_MPOOL_FILE_BUCKET, 0, &htab[i].mtx_hash)) != 0)
+ 				return (ret);
+ 			SH_TAILQ_INIT(&htab[i].hash_bucket);
+-			atomic_init(&htab[i].hash_page_dirty, 0);
++			atomic_init_db(&htab[i].hash_page_dirty, 0);
+ 		}
+ 
+ 		mtx_base = mtx_prev = MUTEX_INVALID;
+@@ -332,7 +332,7 @@ no_prealloc:
+ 		    DB_MUTEX_SHARED, &hp->mtx_hash)) != 0)
+ 			return (ret);
+ 		SH_TAILQ_INIT(&hp->hash_bucket);
+-		atomic_init(&hp->hash_page_dirty, 0);
++		atomic_init_db(&hp->hash_page_dirty, 0);
+ #ifdef HAVE_STATISTICS
+ 		hp->hash_io_wait = 0;
+ 		hp->hash_frozen = hp->hash_thawed = hp->hash_frozen_freed = 0;
+diff --git a/src/mutex/mut_method.c b/src/mutex/mut_method.c
+index 72b34de..a9f9868 100644
+--- a/src/mutex/mut_method.c
++++ b/src/mutex/mut_method.c
+@@ -501,7 +501,7 @@ __atomic_compare_exchange_int(env, v, oldval, newval)
+ 	MUTEX_LOCK(env, mtx);
+ 	ret = atomic_read(v) == oldval;
+ 	if (ret)
+-		atomic_init(v, newval);
++		atomic_init_db(v, newval);
+ 	MUTEX_UNLOCK(env, mtx);
+ 
+ 	return (ret);
+diff --git a/src/mutex/mut_tas.c b/src/mutex/mut_tas.c
+index 7899c4b..d9420fa 100644
+--- a/src/mutex/mut_tas.c
++++ b/src/mutex/mut_tas.c
+@@ -47,7 +47,7 @@ __db_tas_mutex_init(env, mutex, flags)
+ 
+ #ifdef HAVE_SHARED_LATCHES
+ 	if (F_ISSET(mutexp, DB_MUTEX_SHARED))
+-		atomic_init(&mutexp->sharecount, 0);
++		atomic_init_db(&mutexp->sharecount, 0);
+ 	else
+ #endif
+ 	if (MUTEX_INIT(&mutexp->tas)) {
+@@ -643,7 +643,7 @@ was_not_locked:
+ 			F_CLR(mutexp, DB_MUTEX_LOCKED);
+ 			/* Flush flag update before zeroing count */
+ 			MEMBAR_EXIT();
+-			atomic_init(&mutexp->sharecount, 0);
++			atomic_init_db(&mutexp->sharecount, 0);
+ 		} else {
+ 			DB_ASSERT(env, sharecount > 0);
+ 			MEMBAR_EXIT();
diff --git a/pkgs/by-name/db/db62/darwin-mutexes.patch b/pkgs/by-name/db/db62/darwin-mutexes.patch
new file mode 100644
index 000000000000..c0616fda7f7f
--- /dev/null
+++ b/pkgs/by-name/db/db62/darwin-mutexes.patch
@@ -0,0 +1,42 @@
+diff -ur a/dist/aclocal/mutex.m4 b/dist/aclocal/mutex.m4
+--- a/dist/aclocal/mutex.m4	1969-12-31 19:00:01.000000000 -0500
++++ b/dist/aclocal/mutex.m4	2023-06-05 19:14:47.214158196 -0400
+@@ -441,10 +445,11 @@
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
+diff -ur a/src/dbinc/mutex_int.h b/src/dbinc/mutex_int.h
+--- a/src/dbinc/mutex_int.h	1969-12-31 19:00:01.000000000 -0500
++++ b/src/dbinc/mutex_int.h	2023-06-05 19:15:37.510514745 -0400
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
diff --git a/pkgs/by-name/db/db62/package.nix b/pkgs/by-name/db/db62/package.nix
new file mode 100644
index 000000000000..8df51e8276e3
--- /dev/null
+++ b/pkgs/by-name/db/db62/package.nix
@@ -0,0 +1,124 @@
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
+    ./clang-6.0.patch
+    ./CVE-2017-10140-cwd-db_config.patch
+    ./darwin-mutexes.patch
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "db";
+  version = "6.2.32";
+
+  src = fetchurl {
+    url = "https://download.oracle.com/berkeley-db/db-${finalAttrs.version}.tar.gz";
+    sha256 = "1yx8wzhch5wwh016nh0kfxvknjkafv6ybkqh6nh7lxx50jqf5id9";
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
+  doCheck = true;
+
+  checkPhase = ''
+    make examples_c examples_cxx
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://www.oracle.com/database/technologies/related/berkeleydb.html";
+    description = "Berkeley DB";
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/db/CVE-2017-10140-cwd-db_config.patch b/pkgs/development/libraries/db/CVE-2017-10140-cwd-db_config.patch
deleted file mode 100644
index 652e962bbe18..000000000000
--- a/pkgs/development/libraries/db/CVE-2017-10140-cwd-db_config.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- db-5.3.28/src/env/env_open.c.old	2017-06-26 10:32:11.011419981 +0200
-+++ db-5.3.28/src/env/env_open.c	2017-06-26 10:32:46.893721233 +0200
-@@ -473,7 +473,7 @@
- 	env->db_mode = mode == 0 ? DB_MODE_660 : mode;
- 
- 	/* Read the DB_CONFIG file. */
--	if ((ret = __env_read_db_config(env)) != 0)
-+	if (env->db_home != NULL && (ret = __env_read_db_config(env)) != 0)
- 		return (ret);
- 
- 	/*
diff --git a/pkgs/development/libraries/db/clang-6.0.patch b/pkgs/development/libraries/db/clang-6.0.patch
deleted file mode 100644
index a411e60dc39b..000000000000
--- a/pkgs/development/libraries/db/clang-6.0.patch
+++ /dev/null
@@ -1,123 +0,0 @@
-diff --git a/src/dbinc/atomic.h b/src/dbinc/atomic.h
-index e4420aa..4799b5f 100644
---- a/src/dbinc/atomic.h
-+++ b/src/dbinc/atomic.h
-@@ -70,7 +70,7 @@ typedef struct {
-  * These have no memory barriers; the caller must include them when necessary.
-  */
- #define	atomic_read(p)		((p)->value)
--#define	atomic_init(p, val)	((p)->value = (val))
-+#define	atomic_init_db(p, val)	((p)->value = (val))
- 
- #ifdef HAVE_ATOMIC_SUPPORT
- 
-@@ -225,7 +225,7 @@ static inline int __atomic_compare_exchange_int(
- #define	atomic_dec(env, p)	(--(p)->value)
- #define	atomic_compare_exchange(env, p, oldval, newval)		\
- 	(DB_ASSERT(env, atomic_read(p) == (oldval)),		\
--	atomic_init(p, (newval)), 1)
-+	atomic_init_db(p, (newval)), 1)
- #else
- #define	atomic_inc(env, p)	__atomic_inc_int(env, p)
- #define	atomic_dec(env, p)	__atomic_dec_int(env, p)
-diff --git a/src/mp/mp_fget.c b/src/mp/mp_fget.c
-index 59fe9fe..fa4ced7 100644
---- a/src/mp/mp_fget.c
-+++ b/src/mp/mp_fget.c
-@@ -654,7 +654,7 @@ alloc:		/* Allocate a new buffer header and data space. */
- 
- 		/* Initialize enough so we can call __memp_bhfree. */
- 		alloc_bhp->flags = 0;
--		atomic_init(&alloc_bhp->ref, 1);
-+		atomic_init_db(&alloc_bhp->ref, 1);
- #ifdef DIAGNOSTIC
- 		if ((uintptr_t)alloc_bhp->buf & (sizeof(size_t) - 1)) {
- 			__db_errx(env, DB_STR("3025",
-@@ -969,7 +969,7 @@ alloc:		/* Allocate a new buffer header and data space. */
- 			MVCC_MPROTECT(bhp->buf, mfp->pagesize,
- 			    PROT_READ);
- 
--		atomic_init(&alloc_bhp->ref, 1);
-+		atomic_init_db(&alloc_bhp->ref, 1);
- 		MUTEX_LOCK(env, alloc_bhp->mtx_buf);
- 		alloc_bhp->priority = bhp->priority;
- 		alloc_bhp->pgno = bhp->pgno;
-diff --git a/src/mp/mp_mvcc.c b/src/mp/mp_mvcc.c
-index 83c4d72..0a47202 100644
---- a/src/mp/mp_mvcc.c
-+++ b/src/mp/mp_mvcc.c
-@@ -281,7 +281,7 @@ __memp_bh_freeze(dbmp, infop, hp, bhp, need_frozenp)
- #else
- 	memcpy(frozen_bhp, bhp, SSZA(BH, buf));
- #endif
--	atomic_init(&frozen_bhp->ref, 0);
-+	atomic_init_db(&frozen_bhp->ref, 0);
- 	if (mutex != MUTEX_INVALID)
- 		frozen_bhp->mtx_buf = mutex;
- 	else if ((ret = __mutex_alloc(env, MTX_MPOOL_BH,
-@@ -440,7 +440,7 @@ __memp_bh_thaw(dbmp, infop, hp, frozen_bhp, alloc_bhp)
- #endif
- 		alloc_bhp->mtx_buf = mutex;
- 		MUTEX_LOCK(env, alloc_bhp->mtx_buf);
--		atomic_init(&alloc_bhp->ref, 1);
-+		atomic_init_db(&alloc_bhp->ref, 1);
- 		F_CLR(alloc_bhp, BH_FROZEN);
- 	}
- 
-diff --git a/src/mp/mp_region.c b/src/mp/mp_region.c
-index 4d95e4f..e97459c 100644
---- a/src/mp/mp_region.c
-+++ b/src/mp/mp_region.c
-@@ -278,7 +278,7 @@ __memp_init(env, dbmp, reginfo_off, htab_buckets, max_nreg)
- 			     MTX_MPOOL_FILE_BUCKET, 0, &htab[i].mtx_hash)) != 0)
- 				return (ret);
- 			SH_TAILQ_INIT(&htab[i].hash_bucket);
--			atomic_init(&htab[i].hash_page_dirty, 0);
-+			atomic_init_db(&htab[i].hash_page_dirty, 0);
- 		}
- 
- 		mtx_base = mtx_prev = MUTEX_INVALID;
-@@ -332,7 +332,7 @@ no_prealloc:
- 		    DB_MUTEX_SHARED, &hp->mtx_hash)) != 0)
- 			return (ret);
- 		SH_TAILQ_INIT(&hp->hash_bucket);
--		atomic_init(&hp->hash_page_dirty, 0);
-+		atomic_init_db(&hp->hash_page_dirty, 0);
- #ifdef HAVE_STATISTICS
- 		hp->hash_io_wait = 0;
- 		hp->hash_frozen = hp->hash_thawed = hp->hash_frozen_freed = 0;
-diff --git a/src/mutex/mut_method.c b/src/mutex/mut_method.c
-index 72b34de..a9f9868 100644
---- a/src/mutex/mut_method.c
-+++ b/src/mutex/mut_method.c
-@@ -501,7 +501,7 @@ __atomic_compare_exchange_int(env, v, oldval, newval)
- 	MUTEX_LOCK(env, mtx);
- 	ret = atomic_read(v) == oldval;
- 	if (ret)
--		atomic_init(v, newval);
-+		atomic_init_db(v, newval);
- 	MUTEX_UNLOCK(env, mtx);
- 
- 	return (ret);
-diff --git a/src/mutex/mut_tas.c b/src/mutex/mut_tas.c
-index 7899c4b..d9420fa 100644
---- a/src/mutex/mut_tas.c
-+++ b/src/mutex/mut_tas.c
-@@ -47,7 +47,7 @@ __db_tas_mutex_init(env, mutex, flags)
- 
- #ifdef HAVE_SHARED_LATCHES
- 	if (F_ISSET(mutexp, DB_MUTEX_SHARED))
--		atomic_init(&mutexp->sharecount, 0);
-+		atomic_init_db(&mutexp->sharecount, 0);
- 	else
- #endif
- 	if (MUTEX_INIT(&mutexp->tas)) {
-@@ -643,7 +643,7 @@ was_not_locked:
- 			F_CLR(mutexp, DB_MUTEX_LOCKED);
- 			/* Flush flag update before zeroing count */
- 			MEMBAR_EXIT();
--			atomic_init(&mutexp->sharecount, 0);
-+			atomic_init_db(&mutexp->sharecount, 0);
- 		} else {
- 			DB_ASSERT(env, sharecount > 0);
- 			MEMBAR_EXIT();
diff --git a/pkgs/development/libraries/db/darwin-mutexes.patch b/pkgs/development/libraries/db/darwin-mutexes.patch
deleted file mode 100644
index c0616fda7f7f..000000000000
--- a/pkgs/development/libraries/db/darwin-mutexes.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-diff -ur a/dist/aclocal/mutex.m4 b/dist/aclocal/mutex.m4
---- a/dist/aclocal/mutex.m4	1969-12-31 19:00:01.000000000 -0500
-+++ b/dist/aclocal/mutex.m4	2023-06-05 19:14:47.214158196 -0400
-@@ -441,10 +445,11 @@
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
-diff -ur a/src/dbinc/mutex_int.h b/src/dbinc/mutex_int.h
---- a/src/dbinc/mutex_int.h	1969-12-31 19:00:01.000000000 -0500
-+++ b/src/dbinc/mutex_int.h	2023-06-05 19:15:37.510514745 -0400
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
diff --git a/pkgs/development/libraries/db/db-6.2.nix b/pkgs/development/libraries/db/db-6.2.nix
deleted file mode 100644
index 8df51e8276e3..000000000000
--- a/pkgs/development/libraries/db/db-6.2.nix
+++ /dev/null
@@ -1,124 +0,0 @@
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
-    ./clang-6.0.patch
-    ./CVE-2017-10140-cwd-db_config.patch
-    ./darwin-mutexes.patch
-  ];
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "db";
-  version = "6.2.32";
-
-  src = fetchurl {
-    url = "https://download.oracle.com/berkeley-db/db-${finalAttrs.version}.tar.gz";
-    sha256 = "1yx8wzhch5wwh016nh0kfxvknjkafv6ybkqh6nh7lxx50jqf5id9";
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
-  doCheck = true;
-
-  checkPhase = ''
-    make examples_c examples_cxx
-  '';
-
-  __structuredAttrs = true;
-
-  meta = {
-    homepage = "https://www.oracle.com/database/technologies/related/berkeleydb.html";
-    description = "Berkeley DB";
-    license = lib.licenses.agpl3Only;
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0129d5c6cc1f..ee3b66fba620 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4928,7 +4928,6 @@ with pkgs;
   db4 = db48;
   db5 = db53;
   db6 = db60;
-  db62 = callPackage ../development/libraries/db/db-6.2.nix { };
 
   # Multi-arch "drivers" which we want to build for i686.
   driversi686Linux = recurseIntoAttrs {
