From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnulib: drop unused memcpy patches
Date: Tue, 22 Dec 2026 00:11:29 +0000
Message-ID: <605777.patch.dd23643b6f14@nixpkgs.nixlore.dev>
In-Reply-To: <605777@nixpkgs.nixlore.dev>
References: <605777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605777/commits/dd23643b6f14bc082b4f2c05507ecbd896cb34ce
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 .../gnulib/memcpy-fix-backport-250512.patch   |  67 -----------
 pkgs/by-name/gn/gnulib/memcpy-fix.patch       | 107 ------------------
 pkgs/by-name/gn/gnulib/package.nix            |   5 -
 3 files changed, 179 deletions(-)
 delete mode 100644 pkgs/by-name/gn/gnulib/memcpy-fix-backport-250512.patch
 delete mode 100644 pkgs/by-name/gn/gnulib/memcpy-fix.patch

diff --git a/pkgs/by-name/gn/gnulib/memcpy-fix-backport-250512.patch b/pkgs/by-name/gn/gnulib/memcpy-fix-backport-250512.patch
deleted file mode 100644
index 1900b618bc27..000000000000
--- a/pkgs/by-name/gn/gnulib/memcpy-fix-backport-250512.patch
+++ /dev/null
@@ -1,67 +0,0 @@
-Based on https://gitweb.git.savannah.gnu.org/gitweb/?p=gnulib.git;a=commitdiff_plain;h=c44fe03b72687c9e913727724c29bdb49c1f86e3
-
-Backported to 5c5298c4f47bf1912f6317a938df501e680f2bcb for use in packages with older gnulibs
-
-diff --git a/lib/string.in.h b/lib/string.in.h
-index e764221168..db574ca576 100644
---- a/lib/string.in.h
-+++ b/lib/string.in.h
-@@ -214,38 +214,58 @@ _GL_EXTERN_C void free (void *);
- 
- /* Declarations for ISO C N3322.  */
- #if defined __GNUC__ && __GNUC__ >= 15 && !defined __clang__
-+# ifndef memcpy
- _GL_EXTERN_C void *memcpy (void *__dest, const void *__src, size_t __n)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (2, 3);
-+# endif
-+# ifndef memccpy
- _GL_EXTERN_C void *memccpy (void *__dest, const void *__src, int __c, size_t __n)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 4)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (2, 4);
-+# endif
-+# ifndef memmove
- _GL_EXTERN_C void *memmove (void *__dest, const void *__src, size_t __n)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (2, 3);
-+# endif
-+# ifndef strncpy
- _GL_EXTERN_C char *strncpy (char *__dest, const char *__src, size_t __n)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (2, 3);
-+# endif
-+# ifndef strndup
- _GL_EXTERN_C char *strndup (const char *__s, size_t __n)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 2);
-+# endif
-+# ifndef strncat
- _GL_EXTERN_C char *strncat (char *__dest, const char *__src, size_t __n)
-   _GL_ARG_NONNULL ((1)) _GL_ATTRIBUTE_NONNULL_IF_NONZERO (2, 3);
-+# endif
-+# ifndef memcmp
- _GL_EXTERN_C int memcmp (const void *__s1, const void *__s2, size_t __n)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (2, 3);
-+# endif
-+# ifndef strncmp
- _GL_EXTERN_C int strncmp (const char *__s1, const char *__s2, size_t __n)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (2, 3);
--# ifndef __cplusplus
-+# endif
-+# if !defined memchr && !defined __cplusplus
- _GL_EXTERN_C void *memchr (const void *__s, int __c, size_t __n)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3);
- _GL_EXTERN_C void *memrchr (const void *__s, int __c, size_t __n)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3);
- # endif
-+# ifndef memset
- _GL_EXTERN_C void *memset (void *__s, int __c, size_t __n)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3);
-+# endif
-+# ifndef memset_explicit
- _GL_EXTERN_C void *memset_explicit (void *__s, int __c, size_t __n)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3);
-+# endif
- #endif
- 
\ No newline at end of file
diff --git a/pkgs/by-name/gn/gnulib/memcpy-fix.patch b/pkgs/by-name/gn/gnulib/memcpy-fix.patch
deleted file mode 100644
index 8584a773982a..000000000000
--- a/pkgs/by-name/gn/gnulib/memcpy-fix.patch
+++ /dev/null
@@ -1,107 +0,0 @@
-Based on https://gitweb.git.savannah.gnu.org/gitweb/?p=gnulib.git;a=commitdiff_plain;h=c44fe03b72687c9e913727724c29bdb49c1f86e3
-
---- a/lib/string.in.h
-+++ b/lib/string.in.h
-@@ -214,63 +214,83 @@
- 
- /* Declarations for ISO C N3322.  */
- #if defined __GNUC__ && __GNUC__ >= 15 && !defined __clang__
-+# ifndef memcpy
- _GL_EXTERN_C void *memcpy (void *__dest, const void *__src, size_t __n)
--# if __GLIBC__ + (__GLIBC_MINOR__ >= 2) > 2
-+#  if __GLIBC__ + (__GLIBC_MINOR__ >= 2) > 2
-   _GL_ATTRIBUTE_NOTHROW
--# endif
-+#  endif
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (2, 3);
-+# endif
-+# ifndef memccpy
- _GL_EXTERN_C void *memccpy (void *__dest, const void *__src, int __c, size_t __n)
--# if __GLIBC__ + (__GLIBC_MINOR__ >= 2) > 2
-+#  if __GLIBC__ + (__GLIBC_MINOR__ >= 2) > 2
-   _GL_ATTRIBUTE_NOTHROW
--# endif
-+#  endif
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 4)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (2, 4);
-+# endif
-+# ifndef memmove
- _GL_EXTERN_C void *memmove (void *__dest, const void *__src, size_t __n)
--# if __GLIBC__ + (__GLIBC_MINOR__ >= 2) > 2
-+#  if __GLIBC__ + (__GLIBC_MINOR__ >= 2) > 2
-   _GL_ATTRIBUTE_NOTHROW
--# endif
-+#  endif
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (2, 3);
-+# endif
-+# ifndef strncpy
- _GL_EXTERN_C char *strncpy (char *__dest, const char *__src, size_t __n)
--# if __GLIBC__ + (__GLIBC_MINOR__ >= 2) > 2
-+#  if __GLIBC__ + (__GLIBC_MINOR__ >= 2) > 2
-   _GL_ATTRIBUTE_NOTHROW
--# endif
-+#  endif
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (2, 3);
-+# endif
-+# ifndef strndup
- _GL_EXTERN_C char *strndup (const char *__s, size_t __n)
--# if __GLIBC__ + (__GLIBC_MINOR__ >= 2) > 2
-+#  if __GLIBC__ + (__GLIBC_MINOR__ >= 2) > 2
-   _GL_ATTRIBUTE_NOTHROW
--# endif
-+#  endif
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 2);
-+# endif
-+# ifndef strncat
- _GL_EXTERN_C char *strncat (char *__dest, const char *__src, size_t __n)
--# if __GLIBC__ + (__GLIBC_MINOR__ >= 2) > 2
-+#  if __GLIBC__ + (__GLIBC_MINOR__ >= 2) > 2
-   _GL_ATTRIBUTE_NOTHROW
--# endif
-+#  endif
-   _GL_ARG_NONNULL ((1)) _GL_ATTRIBUTE_NONNULL_IF_NONZERO (2, 3);
-+# endif
-+# ifndef memcmp
- _GL_EXTERN_C int memcmp (const void *__s1, const void *__s2, size_t __n)
--# if __GLIBC__ + (__GLIBC_MINOR__ >= 2) > 2
-+#  if __GLIBC__ + (__GLIBC_MINOR__ >= 2) > 2
-   _GL_ATTRIBUTE_NOTHROW
--# endif
-+#  endif
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (2, 3);
-+# endif
-+# ifndef strncmp
- _GL_EXTERN_C int strncmp (const char *__s1, const char *__s2, size_t __n)
--# if __GLIBC__ + (__GLIBC_MINOR__ >= 2) > 2
-+#  if __GLIBC__ + (__GLIBC_MINOR__ >= 2) > 2
-   _GL_ATTRIBUTE_NOTHROW
--# endif
-+#  endif
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (2, 3);
--# ifndef __cplusplus
-+# endif
-+# if !defined memchr && !defined __cplusplus
- _GL_EXTERN_C void *memchr (const void *__s, int __c, size_t __n)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3);
- _GL_EXTERN_C void *memrchr (const void *__s, int __c, size_t __n)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3);
- # endif
-+# ifndef memset
- _GL_EXTERN_C void *memset (void *__s, int __c, size_t __n)
--# if __GLIBC__ + (__GLIBC_MINOR__ >= 2) > 2
-+#  if __GLIBC__ + (__GLIBC_MINOR__ >= 2) > 2
-   _GL_ATTRIBUTE_NOTHROW
--# endif
-+#  endif
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3);
-+# endif
-+# ifndef memset_explicit
- _GL_EXTERN_C void *memset_explicit (void *__s, int __c, size_t __n)
-   _GL_ATTRIBUTE_NONNULL_IF_NONZERO (1, 3);
-+# endif
- #endif
diff --git a/pkgs/by-name/gn/gnulib/package.nix b/pkgs/by-name/gn/gnulib/package.nix
index 48a7df32030c..7a406d86e08c 100644
--- a/pkgs/by-name/gn/gnulib/package.nix
+++ b/pkgs/by-name/gn/gnulib/package.nix
@@ -39,11 +39,6 @@ stdenv.mkDerivation {
   # do not change headers to not update all vendored build files
   dontFixup = true;
 
-  passthru.patches = {
-    memcpy-fix = ./memcpy-fix.patch;
-    memcpy-fix-backport-250512 = ./memcpy-fix-backport-250512.patch;
-  };
-
   __structuredAttrs = true;
 
   meta = {
