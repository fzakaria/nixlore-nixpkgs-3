From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/41] another batch of commits to make nix dependencies work on cygwin
Date: Tue, 26 May 2015 10:35:36 +0000
Message-ID: <8003.patch.4256e1d23214@nixpkgs.nixlore.dev>
In-Reply-To: <8003@nixpkgs.nixlore.dev>
References: <8003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8003/commits/4256e1d23214adc99062e8e96e6fcfdf17385c1d
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../2.7/2.7.5-export-PyNode_SizeOf.patch      |  13 -
 .../interpreters/python/2.7/default.nix       |   1 -
 .../libraries/libiconv/default.nix            |   5 +-
 .../libiconv/libiconv-1.13.1-2.reloc.patch    | 418 ------------------
 .../libiconv/libiconv-1.13.1-2.src.patch      | 147 ------
 .../libiconv/libiconv-1.13.1-2.wchar.patch    | 125 ------
 .../libiconv/libiconv-1.14-reloc.patch        | 269 +++++++++++
 .../libiconv/libiconv-1.14-wchar.patch        | 102 +++++
 .../misc/help2man/1.40.4-cygwin-nls.patch     | 165 +++++++
 .../tools/misc/help2man/default.nix           |   4 +
 .../development/tools/parsing/flex/2.5.39.nix |   2 +-
 pkgs/tools/typesetting/tex/tetex/default.nix  |   6 +-
 pkgs/top-level/perl-packages.nix              |   7 +-
 13 files changed, 553 insertions(+), 711 deletions(-)
 delete mode 100644 pkgs/development/interpreters/python/2.7/2.7.5-export-PyNode_SizeOf.patch
 delete mode 100644 pkgs/development/libraries/libiconv/libiconv-1.13.1-2.reloc.patch
 delete mode 100644 pkgs/development/libraries/libiconv/libiconv-1.13.1-2.src.patch
 delete mode 100644 pkgs/development/libraries/libiconv/libiconv-1.13.1-2.wchar.patch
 create mode 100644 pkgs/development/libraries/libiconv/libiconv-1.14-reloc.patch
 create mode 100644 pkgs/development/libraries/libiconv/libiconv-1.14-wchar.patch
 create mode 100644 pkgs/development/tools/misc/help2man/1.40.4-cygwin-nls.patch

diff --git a/pkgs/development/interpreters/python/2.7/2.7.5-export-PyNode_SizeOf.patch b/pkgs/development/interpreters/python/2.7/2.7.5-export-PyNode_SizeOf.patch
deleted file mode 100644
index e5efd6266902..000000000000
--- a/pkgs/development/interpreters/python/2.7/2.7.5-export-PyNode_SizeOf.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-For the parser extension
-
---- origsrc/Include/node.h	2013-05-11 22:32:41.000000000 -0500
-+++ src/Include/node.h	2013-06-04 02:55:03.949347500 -0500
-@@ -21,7 +21,7 @@ PyAPI_FUNC(int) PyNode_AddChild(node *n,
-                                       char *str, int lineno, int col_offset);
- PyAPI_FUNC(void) PyNode_Free(node *n);
- #ifndef Py_LIMITED_API
--Py_ssize_t _PyNode_SizeOf(node *n);
-+PyAPI_FUNC(Py_ssize_t) _PyNode_SizeOf(node *n);
- #endif
- 
- /* Node access functions */
diff --git a/pkgs/development/interpreters/python/2.7/default.nix b/pkgs/development/interpreters/python/2.7/default.nix
index eb3586a9d034..43f7739f0e03 100644
--- a/pkgs/development/interpreters/python/2.7/default.nix
+++ b/pkgs/development/interpreters/python/2.7/default.nix
@@ -50,7 +50,6 @@ let
       ./2.7.3-dylib.patch
       ./2.7.3-getpath-exe-extension.patch
       ./2.7.3-no-libm.patch
-      ./2.7.5-export-PyNode_SizeOf.patch
     ];
 
   preConfigure = ''
diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
index c87ac6a072e9..ec0b22106804 100644
--- a/pkgs/development/libraries/libiconv/default.nix
+++ b/pkgs/development/libraries/libiconv/default.nix
@@ -11,9 +11,8 @@ stdenv.mkDerivation rec {
   };
 
   patches = stdenv.lib.optionals stdenv.isCygwin [
-    ./libiconv-1.13.1-2.reloc.patch
-    ./libiconv-1.13.1-2.src.patch
-    ./libiconv-1.13.1-2.wchar.patch
+    ./libiconv-1.14-reloc.patch
+    ./libiconv-1.14-wchar.patch
   ];
 
   # On Cygwin, Libtool produces a `.dll.a', which is not a "real" DLL
diff --git a/pkgs/development/libraries/libiconv/libiconv-1.13.1-2.reloc.patch b/pkgs/development/libraries/libiconv/libiconv-1.13.1-2.reloc.patch
deleted file mode 100644
index db4d01d055b6..000000000000
--- a/pkgs/development/libraries/libiconv/libiconv-1.13.1-2.reloc.patch
+++ /dev/null
@@ -1,418 +0,0 @@
-diff -urN old//libiconv-1.13.1/lib/relocatable.c new//libiconv-1.13.1/lib/relocatable.c
---- old/lib/relocatable.c	2009-06-21 07:17:33.000000000 -0400
-+++ new/lib/relocatable.c	2011-01-27 21:36:15.149000000 -0500
-@@ -43,7 +43,7 @@
- # include "xalloc.h"
- #endif
- 
--#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__
-+#if defined _WIN32 || defined __WIN32__
- # define WIN32_LEAN_AND_MEAN
- # include <windows.h>
- #endif
-@@ -70,8 +70,8 @@
-    ISSLASH(C)           tests whether C is a directory separator character.
-    IS_PATH_WITH_DIR(P)  tests whether P contains a directory specification.
-  */
--#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__ || defined __EMX__ || defined __DJGPP__
--  /* Win32, Cygwin, OS/2, DOS */
-+#if defined _WIN32 || defined __WIN32__ || defined __EMX__ || defined __DJGPP__
-+  /* Win32, OS/2, DOS */
- # define ISSLASH(C) ((C) == '/' || (C) == '\\')
- # define HAS_DEVICE(P) \
-     ((((P)[0] >= 'A' && (P)[0] <= 'Z') || ((P)[0] >= 'a' && (P)[0] <= 'z')) \
-@@ -80,7 +80,7 @@
-     (strchr (P, '/') != NULL || strchr (P, '\\') != NULL || HAS_DEVICE (P))
- # define FILE_SYSTEM_PREFIX_LEN(P) (HAS_DEVICE (P) ? 2 : 0)
- #else
--  /* Unix */
-+  /* Unix, Cygwin */
- # define ISSLASH(C) ((C) == '/')
- # define IS_PATH_WITH_DIR(P) (strchr (P, '/') != NULL)
- # define FILE_SYSTEM_PREFIX_LEN(P) 0
-@@ -281,7 +281,7 @@
- /* Full pathname of shared library, or NULL.  */
- static char *shared_library_fullname;
- 
--#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__
-+#if defined _WIN32 || defined __WIN32__
- 
- /* Determine the full pathname of the shared library when it is loaded.  */
- 
-@@ -303,37 +303,20 @@
- 	/* Shouldn't happen.  */
- 	return FALSE;
- 
--      {
--#if defined __CYGWIN__
--	/* On Cygwin, we need to convert paths coming from Win32 system calls
--	   to the Unix-like slashified notation.  */
--	static char location_as_posix_path[2 * MAX_PATH];
--	/* There's no error return defined for cygwin_conv_to_posix_path.
--	   See cygwin-api/func-cygwin-conv-to-posix-path.html.
--	   Does it overflow the buffer of expected size MAX_PATH or does it
--	   truncate the path?  I don't know.  Let's catch both.  */
--	cygwin_conv_to_posix_path (location, location_as_posix_path);
--	location_as_posix_path[MAX_PATH - 1] = '\0';
--	if (strlen (location_as_posix_path) >= MAX_PATH - 1)
--	  /* A sign of buffer overflow or path truncation.  */
--	  return FALSE;
--	shared_library_fullname = strdup (location_as_posix_path);
--#else
--	shared_library_fullname = strdup (location);
--#endif
--      }
-+      shared_library_fullname = strdup (location);
-     }
- 
-   return TRUE;
- }
- 
--#else /* Unix except Cygwin */
-+#else /* Unix or Cygwin */
- 
- static void
- find_shared_library_fullname ()
- {
--#if defined __linux__ && __GLIBC__ >= 2
--  /* Linux has /proc/self/maps. glibc 2 has the getline() function.  */
-+#if (defined __linux__ && __GLIBC__ >= 2) || defined __CYGWIN__
-+  /* Linux has /proc/self/maps. glibc 2 has the getline() function.
-+     Cygwin as well.  */
-   FILE *fp;
- 
-   /* Open the current process' maps file.  It describes one VMA per line.  */
-@@ -378,7 +361,7 @@
- #endif
- }
- 
--#endif /* (WIN32 or Cygwin) / (Unix except Cygwin) */
-+#endif /* WIN32 / (Unix or Cygwin) */
- 
- /* Return the full pathname of the current shared library.
-    Return NULL if unknown.
-@@ -386,7 +369,7 @@
- static char *
- get_shared_library_fullname ()
- {
--#if !(defined _WIN32 || defined __WIN32__ || defined __CYGWIN__)
-+#if !(defined _WIN32 || defined __WIN32__)
-   static bool tried_find_shared_library_fullname;
-   if (!tried_find_shared_library_fullname)
-     {
-diff -urN old//libiconv-1.13.1/libcharset/lib/relocatable.c new//libiconv-1.13.1/libcharset/lib/relocatable.c
---- old/libcharset/lib/relocatable.c	2009-06-21 07:17:33.000000000 -0400
-+++ new/libcharset/lib/relocatable.c	2011-01-27 21:37:44.462000000 -0500
-@@ -43,7 +43,7 @@
- # include "xalloc.h"
- #endif
- 
--#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__
-+#if defined _WIN32 || defined __WIN32__
- # define WIN32_LEAN_AND_MEAN
- # include <windows.h>
- #endif
-@@ -70,8 +70,8 @@
-    ISSLASH(C)           tests whether C is a directory separator character.
-    IS_PATH_WITH_DIR(P)  tests whether P contains a directory specification.
-  */
--#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__ || defined __EMX__ || defined __DJGPP__
--  /* Win32, Cygwin, OS/2, DOS */
-+#if defined _WIN32 || defined __WIN32__ || defined __EMX__ || defined __DJGPP__
-+  /* Win32, OS/2, DOS */
- # define ISSLASH(C) ((C) == '/' || (C) == '\\')
- # define HAS_DEVICE(P) \
-     ((((P)[0] >= 'A' && (P)[0] <= 'Z') || ((P)[0] >= 'a' && (P)[0] <= 'z')) \
-@@ -80,7 +80,7 @@
-     (strchr (P, '/') != NULL || strchr (P, '\\') != NULL || HAS_DEVICE (P))
- # define FILE_SYSTEM_PREFIX_LEN(P) (HAS_DEVICE (P) ? 2 : 0)
- #else
--  /* Unix */
-+  /* Unix, Cygwin */
- # define ISSLASH(C) ((C) == '/')
- # define IS_PATH_WITH_DIR(P) (strchr (P, '/') != NULL)
- # define FILE_SYSTEM_PREFIX_LEN(P) 0
-@@ -290,7 +290,7 @@
- /* Full pathname of shared library, or NULL.  */
- static char *shared_library_fullname;
- 
--#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__
-+#if defined _WIN32 || defined __WIN32__
- 
- /* Determine the full pathname of the shared library when it is loaded.  */
- 
-@@ -312,37 +312,20 @@
- 	/* Shouldn't happen.  */
- 	return FALSE;
- 
--      {
--#if defined __CYGWIN__
--	/* On Cygwin, we need to convert paths coming from Win32 system calls
--	   to the Unix-like slashified notation.  */
--	static char location_as_posix_path[2 * MAX_PATH];
--	/* There's no error return defined for cygwin_conv_to_posix_path.
--	   See cygwin-api/func-cygwin-conv-to-posix-path.html.
--	   Does it overflow the buffer of expected size MAX_PATH or does it
--	   truncate the path?  I don't know.  Let's catch both.  */
--	cygwin_conv_to_posix_path (location, location_as_posix_path);
--	location_as_posix_path[MAX_PATH - 1] = '\0';
--	if (strlen (location_as_posix_path) >= MAX_PATH - 1)
--	  /* A sign of buffer overflow or path truncation.  */
--	  return FALSE;
--	shared_library_fullname = strdup (location_as_posix_path);
--#else
--	shared_library_fullname = strdup (location);
--#endif
--      }
-+      shared_library_fullname = strdup (location);
-     }
- 
-   return TRUE;
- }
- 
--#else /* Unix except Cygwin */
-+#else /* Unix or Cygwin */
- 
- static void
- find_shared_library_fullname ()
- {
--#if defined __linux__ && __GLIBC__ >= 2
--  /* Linux has /proc/self/maps. glibc 2 has the getline() function.  */
-+#if (defined __linux__ && __GLIBC__ >= 2) || defined __CYGWIN__
-+  /* Linux has /proc/self/maps. glibc 2 has the getline() function.
-+     Cygwin as well.  */
-   FILE *fp;
- 
-   /* Open the current process' maps file.  It describes one VMA per line.  */
-@@ -387,7 +370,7 @@
- #endif
- }
- 
--#endif /* (WIN32 or Cygwin) / (Unix except Cygwin) */
-+#endif /* WIN32 / (Unix or Cygwin) */
- 
- /* Return the full pathname of the current shared library.
-    Return NULL if unknown.
-@@ -395,7 +378,7 @@
- static char *
- get_shared_library_fullname ()
- {
--#if !(defined _WIN32 || defined __WIN32__ || defined __CYGWIN__)
-+#if !(defined _WIN32 || defined __WIN32__)
-   static bool tried_find_shared_library_fullname;
-   if (!tried_find_shared_library_fullname)
-     {
-diff -urN old/srclib/progreloc.c new/srclib/progreloc.c
---- old/srclib/progreloc.c	2009-06-21 07:31:08.000000000 -0400
-+++ new/srclib/progreloc.c	2011-01-27 21:32:15.012000000 -0500
-@@ -38,7 +38,7 @@
- # define WIN32_NATIVE
- #endif
- 
--#if defined WIN32_NATIVE || defined __CYGWIN__
-+#if defined WIN32_NATIVE
- # define WIN32_LEAN_AND_MEAN
- # include <windows.h>
- #endif
-@@ -64,8 +64,8 @@
-    ISSLASH(C)           tests whether C is a directory separator character.
-    IS_PATH_WITH_DIR(P)  tests whether P contains a directory specification.
-  */
--#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__ || defined __EMX__ || defined __DJGPP__
--  /* Win32, Cygwin, OS/2, DOS */
-+#if defined _WIN32 || defined __WIN32__ || defined __EMX__ || defined __DJGPP__
-+  /* Win32, OS/2, DOS */
- # define ISSLASH(C) ((C) == '/' || (C) == '\\')
- # define HAS_DEVICE(P) \
-     ((((P)[0] >= 'A' && (P)[0] <= 'Z') || ((P)[0] >= 'a' && (P)[0] <= 'z')) \
-@@ -74,7 +74,7 @@
-     (strchr (P, '/') != NULL || strchr (P, '\\') != NULL || HAS_DEVICE (P))
- # define FILE_SYSTEM_PREFIX_LEN(P) (HAS_DEVICE (P) ? 2 : 0)
- #else
--  /* Unix */
-+  /* Unix, Cygwin */
- # define ISSLASH(C) ((C) == '/')
- # define IS_PATH_WITH_DIR(P) (strchr (P, '/') != NULL)
- # define FILE_SYSTEM_PREFIX_LEN(P) 0
-@@ -90,7 +90,7 @@
- 
- #if ENABLE_RELOCATABLE
- 
--#ifdef __linux__
-+#if defined __linux__ || defined __CYGWIN__
- /* File descriptor of the executable.
-    (Only used to verify that we find the correct executable.)  */
- static int executable_fd = -1;
-@@ -100,12 +100,12 @@
- static bool
- maybe_executable (const char *filename)
- {
--  /* Woe32 lacks the access() function, but Cygwin doesn't.  */
--#if !(defined WIN32_NATIVE && !defined __CYGWIN__)
-+  /* Woe32 lacks the access() function.  */
-+#ifndef WIN32_NATIVE
-   if (access (filename, X_OK) < 0)
-     return false;
- 
--#ifdef __linux__
-+#if defined __linux__ || defined __CYGWIN__
-   if (executable_fd >= 0)
-     {
-       /* If we already have an executable_fd, check that filename points to
-@@ -136,7 +136,7 @@
- static char *
- find_executable (const char *argv0)
- {
--#if defined WIN32_NATIVE || defined __CYGWIN__
-+#if defined WIN32_NATIVE
-   char location[MAX_PATH];
-   int length = GetModuleFileName (NULL, location, sizeof (location));
-   if (length < 0)
-@@ -144,36 +144,15 @@
-   if (!IS_PATH_WITH_DIR (location))
-     /* Shouldn't happen.  */
-     return NULL;
--  {
--#if defined __CYGWIN__
--    /* cygwin-1.5.13 (2005-03-01) or newer would also allow a Linux-like
--       implementation: readlink of "/proc/self/exe".  But using the
--       result of the Win32 system call is simpler and is consistent with the
--       code in relocatable.c.  */
--    /* On Cygwin, we need to convert paths coming from Win32 system calls
--       to the Unix-like slashified notation.  */
--    static char location_as_posix_path[2 * MAX_PATH];
--    /* There's no error return defined for cygwin_conv_to_posix_path.
--       See cygwin-api/func-cygwin-conv-to-posix-path.html.
--       Does it overflow the buffer of expected size MAX_PATH or does it
--       truncate the path?  I don't know.  Let's catch both.  */
--    cygwin_conv_to_posix_path (location, location_as_posix_path);
--    location_as_posix_path[MAX_PATH - 1] = '\0';
--    if (strlen (location_as_posix_path) >= MAX_PATH - 1)
--      /* A sign of buffer overflow or path truncation.  */
--      return NULL;
--    /* Call canonicalize_file_name, because Cygwin supports symbolic links.  */
--    return canonicalize_file_name (location_as_posix_path);
--#else
--    return xstrdup (location);
--#endif
--  }
--#else /* Unix && !Cygwin */
--#ifdef __linux__
--  /* The executable is accessible as /proc/<pid>/exe.  In newer Linux
--     versions, also as /proc/self/exe.  Linux >= 2.1 provides a symlink
--     to the true pathname; older Linux versions give only device and ino,
--     enclosed in brackets, which we cannot use here.  */
-+
-+  return xstrdup (location);
-+
-+#else /* Unix or Cygwin */
-+#if defined __linux__ || defined __CYGWIN__
-+  /* The executable is accessible as /proc/<pid>/exe.  In Cygwin and in
-+     newer Linux versions, also as /proc/self/exe.  Linux >= 2.1 provides
-+     a symlink to the true pathname; older Linux versions give only device
-+     and ino, enclosed in brackets, which we cannot use here.  */
-   {
-     char *link;
- 
-diff -urN old/srclib/relocatable.c new/srclib/relocatable.c
---- old/srclib/relocatable.c	2009-06-21 07:31:08.000000000 -0400
-+++ new/srclib/relocatable.c	2011-01-27 21:34:51.320000000 -0500
-@@ -43,7 +43,7 @@
- # include "xalloc.h"
- #endif
- 
--#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__
-+#if defined _WIN32 || defined __WIN32__
- # define WIN32_LEAN_AND_MEAN
- # include <windows.h>
- #endif
-@@ -70,8 +70,8 @@
-    ISSLASH(C)           tests whether C is a directory separator character.
-    IS_PATH_WITH_DIR(P)  tests whether P contains a directory specification.
-  */
--#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__ || defined __EMX__ || defined __DJGPP__
--  /* Win32, Cygwin, OS/2, DOS */
-+#if defined _WIN32 || defined __WIN32__ || defined __EMX__ || defined __DJGPP__
-+  /* Win32, OS/2, DOS */
- # define ISSLASH(C) ((C) == '/' || (C) == '\\')
- # define HAS_DEVICE(P) \
-     ((((P)[0] >= 'A' && (P)[0] <= 'Z') || ((P)[0] >= 'a' && (P)[0] <= 'z')) \
-@@ -80,7 +80,7 @@
-     (strchr (P, '/') != NULL || strchr (P, '\\') != NULL || HAS_DEVICE (P))
- # define FILE_SYSTEM_PREFIX_LEN(P) (HAS_DEVICE (P) ? 2 : 0)
- #else
--  /* Unix */
-+  /* Unix, Cygwin */
- # define ISSLASH(C) ((C) == '/')
- # define IS_PATH_WITH_DIR(P) (strchr (P, '/') != NULL)
- # define FILE_SYSTEM_PREFIX_LEN(P) 0
-@@ -290,7 +290,7 @@
- /* Full pathname of shared library, or NULL.  */
- static char *shared_library_fullname;
- 
--#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__
-+#if defined _WIN32 || defined __WIN32__
- 
- /* Determine the full pathname of the shared library when it is loaded.  */
- 
-@@ -312,37 +312,20 @@
- 	/* Shouldn't happen.  */
- 	return FALSE;
- 
--      {
--#if defined __CYGWIN__
--	/* On Cygwin, we need to convert paths coming from Win32 system calls
--	   to the Unix-like slashified notation.  */
--	static char location_as_posix_path[2 * MAX_PATH];
--	/* There's no error return defined for cygwin_conv_to_posix_path.
--	   See cygwin-api/func-cygwin-conv-to-posix-path.html.
--	   Does it overflow the buffer of expected size MAX_PATH or does it
--	   truncate the path?  I don't know.  Let's catch both.  */
--	cygwin_conv_to_posix_path (location, location_as_posix_path);
--	location_as_posix_path[MAX_PATH - 1] = '\0';
--	if (strlen (location_as_posix_path) >= MAX_PATH - 1)
--	  /* A sign of buffer overflow or path truncation.  */
--	  return FALSE;
--	shared_library_fullname = strdup (location_as_posix_path);
--#else
--	shared_library_fullname = strdup (location);
--#endif
--      }
-+      shared_library_fullname = strdup (location);
-     }
- 
-   return TRUE;
- }
- 
--#else /* Unix except Cygwin */
-+#else /* Unix or Cygwin */
- 
- static void
- find_shared_library_fullname ()
- {
--#if defined __linux__ && __GLIBC__ >= 2
--  /* Linux has /proc/self/maps. glibc 2 has the getline() function.  */
-+#if (defined __linux__ && __GLIBC__ >= 2) || defined __CYGWIN__
-+  /* Linux has /proc/self/maps. glibc 2 has the getline() function.
-+     Cygwin as well.  */
-   FILE *fp;
- 
-   /* Open the current process' maps file.  It describes one VMA per line.  */
-@@ -387,7 +370,7 @@
- #endif
- }
- 
--#endif /* (WIN32 or Cygwin) / (Unix except Cygwin) */
-+#endif /* WIN32 / (Unix or Cygwin) */
- 
- /* Return the full pathname of the current shared library.
-    Return NULL if unknown.
-@@ -395,7 +378,7 @@
- static char *
- get_shared_library_fullname ()
- {
--#if !(defined _WIN32 || defined __WIN32__ || defined __CYGWIN__)
-+#if !(defined _WIN32 || defined __WIN32__ )
-   static bool tried_find_shared_library_fullname;
-   if (!tried_find_shared_library_fullname)
-     {
diff --git a/pkgs/development/libraries/libiconv/libiconv-1.13.1-2.src.patch b/pkgs/development/libraries/libiconv/libiconv-1.13.1-2.src.patch
deleted file mode 100644
index 7314114fb03b..000000000000
--- a/pkgs/development/libraries/libiconv/libiconv-1.13.1-2.src.patch
+++ /dev/null
@@ -1,147 +0,0 @@
---- origsrc/libiconv-1.13.1/Makefile.devel	2009-06-21 07:17:33.000000000 -0400
-+++ src/Makefile.devel	2011-01-27 21:42:32.629000000 -0500
-@@ -4,8 +4,8 @@
- 
- SHELL = /bin/sh
- MAKE = make
--AUTOCONF = autoconf-2.63
--AUTOHEADER = autoheader-2.63
-+AUTOCONF = autoconf-2.68
-+AUTOHEADER = autoheader-2.68
- AUTOMAKE = automake-1.11
- ACLOCAL = aclocal-1.11
- GPERF = gperf
---- origsrc/configure.ac	2009-06-30 16:48:03.000000000 -0400
-+++ src/configure.ac	2011-01-27 22:37:30.932000000 -0500
-@@ -16,10 +16,11 @@ dnl License along with the GNU LIBICONV
- dnl If not, write to the Free Software Foundation, Inc., 51 Franklin Street,
- dnl Fifth Floor, Boston, MA 02110-1301, USA.
- 
--AC_PREREQ([2.60])
-+AC_PREREQ([2.68])
- AC_INIT
- AC_CONFIG_SRCDIR([lib/iconv.c])
- AC_CONFIG_AUX_DIR([build-aux])
-+AC_CONFIG_MACRO_DIR([m4])
- AM_INIT_AUTOMAKE([libiconv], [1.13.1])
- AC_CONFIG_HEADERS([config.h lib/config.h])
- AC_PROG_MAKE_SET
-@@ -133,8 +134,8 @@ AC_SUBST([USE_MBSTATE_T])
- 
- AC_CACHE_CHECK([whether <wchar.h> is standalone],
-   [gl_cv_header_wchar_h_standalone],
--  [AC_COMPILE_IFELSE([[#include <wchar.h>
--wchar_t w;]],
-+  [AC_COMPILE_IFELSE([AC_LANG_SOURCE([[#include <wchar.h>
-+wchar_t w;]])],
-     [gl_cv_header_wchar_h_standalone=yes],
-     [gl_cv_header_wchar_h_standalone=no])])
- if test $gl_cv_header_wchar_h_standalone = yes; then
---- origsrc/libcharset/Makefile.devel	2009-06-21 07:17:33.000000000 -0400
-+++ src/libcharset/Makefile.devel	2011-01-27 21:42:32.665000000 -0500
-@@ -3,8 +3,8 @@
- 
- SHELL = /bin/sh
- MAKE = make
--AUTOCONF = autoconf-2.63
--AUTOHEADER = autoheader-2.63
-+AUTOCONF = autoconf-2.68
-+AUTOHEADER = autoheader-2.68
- ACLOCAL = aclocal-1.11
- CP = cp
- RM = rm -f
---- origsrc/libcharset/configure.ac	2009-06-21 07:17:33.000000000 -0400
-+++ src/libcharset/configure.ac	2011-01-27 21:42:32.690000000 -0500
-@@ -16,13 +16,14 @@ dnl along with the GNU CHARSET Library;
- dnl write to the Free Software Foundation, Inc., 51 Franklin Street,
- dnl Fifth Floor, Boston, MA 02110-1301, USA.
- 
--AC_PREREQ([2.13])
-+AC_PREREQ([2.68])
- 
- PACKAGE=libcharset
- VERSION=1.4
- 
- AC_INIT([lib/localcharset.c])
- AC_CONFIG_AUX_DIR([build-aux])
-+AC_CONFIG_MACRO_DIR([m4])
- AC_CONFIG_HEADER([config.h])
- AC_PROG_MAKE_SET
- AC_SUBST([PACKAGE])
---- origsrc/preload/Makefile.devel	2009-06-21 07:17:33.000000000 -0400
-+++ src/preload/Makefile.devel	2011-01-27 21:42:32.715000000 -0500
-@@ -3,7 +3,7 @@
- 
- SHELL = /bin/sh
- MAKE = make
--AUTOCONF = autoconf-2.63
-+AUTOCONF = autoconf-2.68
- ACLOCAL = aclocal-1.11
- CP = cp
- RM = rm -f
---- origsrc/preload/configure.ac	2009-06-21 07:17:33.000000000 -0400
-+++ src/preload/configure.ac	2011-01-27 21:42:32.731000000 -0500
-@@ -16,13 +16,14 @@ dnl along with the GNU LIBICONV Library;
- dnl write to the Free Software Foundation, Inc., 51 Franklin Street,
- dnl Fifth Floor, Boston, MA 02110-1301, USA.
- 
--AC_PREREQ([2.60])
-+AC_PREREQ([2.68])
- 
- PACKAGE=libiconv
- VERSION=0
- 
- AC_INIT([configure.ac])
- AC_CONFIG_AUX_DIR([../build-aux])
-+AC_CONFIG_MACRO_DIR([../m4])
- AC_PROG_MAKE_SET
- AC_SUBST([PACKAGE])
- AC_SUBST([VERSION])
---- origsrc/srclib/xreadlink.c	2009-06-21 07:31:09.000000000 -0400
-+++ src/srclib/xreadlink.c	2011-01-27 21:42:32.754000000 -0500
-@@ -38,7 +38,9 @@ char *
- xreadlink (char const *filename)
- {
-   char *result = areadlink (filename);
-+#ifndef NO_XMALLOC
-   if (result == NULL && errno == ENOMEM)
-     xalloc_die ();
-+#endif
-   return result;
- }
---- origsrc/srcm4/include_next.m4	2009-06-21 07:31:09.000000000 -0400
-+++ src/srcm4/include_next.m4	2011-01-27 22:05:24.049000000 -0500
-@@ -68,10 +68,10 @@ EOF
- EOF
-      gl_save_CPPFLAGS="$CPPFLAGS"
-      CPPFLAGS="$gl_save_CPPFLAGS -Iconftestd1b -Iconftestd2"
--     AC_COMPILE_IFELSE([#include <conftest.h>],
-+     AC_COMPILE_IFELSE([AC_LANG_DEFINES_PROVIDED[#include <conftest.h>]],
-        [gl_cv_have_include_next=yes],
-        [CPPFLAGS="$gl_save_CPPFLAGS -Iconftestd1a -Iconftestd2"
--        AC_COMPILE_IFELSE([#include <conftest.h>],
-+        AC_COMPILE_IFELSE([AC_LANG_DEFINES_PROVIDED[#include <conftest.h>]],
-           [gl_cv_have_include_next=buggy],
-           [gl_cv_have_include_next=no])
-        ])
-@@ -185,3 +185,7 @@ AC_DEFUN([gl_CHECK_NEXT_HEADERS],
-        [$gl_next_as_first_directive])
-      AS_VAR_POPDEF([gl_next_header])])
- ])
-+
-+# Autoconf 2.68 added warnings for our use of AC_COMPILE_IFELSE;
-+# this fallback is safe for all earlier autoconf versions.
-+m4_define_default([AC_LANG_DEFINES_PROVIDED])
---- origsrc/srcm4/wchar.m4	2009-06-21 07:31:09.000000000 -0400
-+++ src/srcm4/wchar.m4	2011-01-27 22:36:18.057000000 -0500
-@@ -14,8 +14,8 @@ AC_DEFUN([gl_WCHAR_H],
-   AC_REQUIRE([gl_WCHAR_H_DEFAULTS])
-   AC_CACHE_CHECK([whether <wchar.h> is standalone],
-     [gl_cv_header_wchar_h_standalone],
--    [AC_COMPILE_IFELSE([[#include <wchar.h>
--wchar_t w;]],
-+    [AC_COMPILE_IFELSE([AC_LANG_SOURCE([[#include <wchar.h>
-+wchar_t w;]])],
-       [gl_cv_header_wchar_h_standalone=yes],
-       [gl_cv_header_wchar_h_standalone=no])])
- 
diff --git a/pkgs/development/libraries/libiconv/libiconv-1.13.1-2.wchar.patch b/pkgs/development/libraries/libiconv/libiconv-1.13.1-2.wchar.patch
deleted file mode 100644
index 44d05eb5a03c..000000000000
--- a/pkgs/development/libraries/libiconv/libiconv-1.13.1-2.wchar.patch
+++ /dev/null
@@ -1,125 +0,0 @@
---- libiconv-1.13.1.orig/lib/iconv.c	2009-06-21 13:17:33.000000000 +0200
-+++ libiconv-1.13.1/lib/iconv.c	2011-01-27 12:46:21.544296281 +0100
-@@ -550,7 +550,7 @@ const char * iconv_canonicalize (const c
-     if (ap->encoding_index == ei_local_wchar_t) {
-       /* On systems which define __STDC_ISO_10646__, wchar_t is Unicode.
-          This is also the case on native Woe32 systems.  */
--#if __STDC_ISO_10646__ || ((defined _WIN32 || defined __WIN32__) && !defined __CYGWIN__)
-+#if __STDC_ISO_10646__ || defined _WIN32 || defined __WIN32__
-       if (sizeof(wchar_t) == 4) {
-         index = ei_ucs4internal;
-         break;
---- libiconv-1.13.1.orig/lib/iconv_open1.h	2009-06-21 13:17:33.000000000 +0200
-+++ libiconv-1.13.1/lib/iconv_open1.h	2011-01-27 12:47:03.119371056 +0100
-@@ -98,7 +98,7 @@
-     if (ap->encoding_index == ei_local_wchar_t) {
-       /* On systems which define __STDC_ISO_10646__, wchar_t is Unicode.
-          This is also the case on native Woe32 systems.  */
--#if __STDC_ISO_10646__ || ((defined _WIN32 || defined __WIN32__) && !defined __CYGWIN__)
-+#if __STDC_ISO_10646__ || defined _WIN32 || defined __WIN32__
-       if (sizeof(wchar_t) == 4) {
-         to_index = ei_ucs4internal;
-         break;
-@@ -174,7 +174,7 @@
-     if (ap->encoding_index == ei_local_wchar_t) {
-       /* On systems which define __STDC_ISO_10646__, wchar_t is Unicode.
-          This is also the case on native Woe32 systems.  */
--#if __STDC_ISO_10646__ || ((defined _WIN32 || defined __WIN32__) && !defined __CYGWIN__)
-+#if __STDC_ISO_10646__ || defined _WIN32 || defined __WIN32__
-       if (sizeof(wchar_t) == 4) {
-         from_index = ei_ucs4internal;
-         break;
---- libiconv-1.13.1.orig/libcharset/lib/localcharset.c	2009-06-21 13:17:33.000000000 +0200
-+++ libiconv-1.13.1/libcharset/lib/localcharset.c	2011-01-27 11:53:33.201852883 +0100
-@@ -52,10 +52,6 @@
- #   include <locale.h>
- #  endif
- # endif
--# ifdef __CYGWIN__
--#  define WIN32_LEAN_AND_MEAN
--#  include <windows.h>
--# endif
- #elif defined WIN32_NATIVE
- # define WIN32_LEAN_AND_MEAN
- # include <windows.h>
-@@ -117,7 +113,7 @@ get_charset_aliases (void)
-   cp = charset_aliases;
-   if (cp == NULL)
-     {
--#if !(defined DARWIN7 || defined VMS || defined WIN32_NATIVE || defined __CYGWIN__)
-+#if !(defined DARWIN7 || defined VMS || defined WIN32_NATIVE)
-       FILE *fp;
-       const char *dir;
-       const char *base = "charset.alias";
-@@ -276,7 +272,7 @@ get_charset_aliases (void)
- 	   "DECKOREAN" "\0" "EUC-KR" "\0";
- # endif
- 
--# if defined WIN32_NATIVE || defined __CYGWIN__
-+# if defined WIN32_NATIVE
-       /* To avoid the troubles of installing a separate file in the same
- 	 directory as the DLL and of retrieving the DLL's directory at
- 	 runtime, simply inline the aliases here.  */
-@@ -332,55 +328,14 @@ locale_charset (void)
- 
- # if HAVE_LANGINFO_CODESET
- 
--  /* Most systems support nl_langinfo (CODESET) nowadays.  */
--  codeset = nl_langinfo (CODESET);
--
--#  ifdef __CYGWIN__
--  /* Cygwin 2006 does not have locales.  nl_langinfo (CODESET) always
--     returns "US-ASCII".  As long as this is not fixed, return the suffix
--     of the locale name from the environment variables (if present) or
--     the codepage as a number.  */
--  if (codeset != NULL && strcmp (codeset, "US-ASCII") == 0)
--    {
--      const char *locale;
--      static char buf[2 + 10 + 1];
-+  /* Most systems support nl_langinfo (CODESET) nowadays.
-+  
-+     POSIX allows that the returned pointer may point to a static area that
-+     may be overwritten by subsequent calls to setlocale or nl_langinfo. */
-+  static char codeset_buf[64];
- 
--      locale = getenv ("LC_ALL");
--      if (locale == NULL || locale[0] == '\0')
--	{
--	  locale = getenv ("LC_CTYPE");
--	  if (locale == NULL || locale[0] == '\0')
--	    locale = getenv ("LANG");
--	}
--      if (locale != NULL && locale[0] != '\0')
--	{
--	  /* If the locale name contains an encoding after the dot, return
--	     it.  */
--	  const char *dot = strchr (locale, '.');
--
--	  if (dot != NULL)
--	    {
--	      const char *modifier;
--
--	      dot++;
--	      /* Look for the possible @... trailer and remove it, if any.  */
--	      modifier = strchr (dot, '@');
--	      if (modifier == NULL)
--		return dot;
--	      if (modifier - dot < sizeof (buf))
--		{
--		  memcpy (buf, dot, modifier - dot);
--		  buf [modifier - dot] = '\0';
--		  return buf;
--		}
--	    }
--	}
--
--      /* Woe32 has a function returning the locale's codepage as a number.  */
--      sprintf (buf, "CP%u", GetACP ());
--      codeset = buf;
--    }
--#  endif
-+  codeset_buf[0] = '\0';
-+  codeset = strncat (codeset_buf, nl_langinfo (CODESET), sizeof (codeset_buf));
- 
- # else
- 
diff --git a/pkgs/development/libraries/libiconv/libiconv-1.14-reloc.patch b/pkgs/development/libraries/libiconv/libiconv-1.14-reloc.patch
new file mode 100644
index 000000000000..005e3379d165
--- /dev/null
+++ b/pkgs/development/libraries/libiconv/libiconv-1.14-reloc.patch
@@ -0,0 +1,269 @@
+--- libiconv-1.14/lib/relocatable.c	2011-08-07 13:48:03.000000000 -0400
++++ libiconv-1.14/lib/relocatable.c	2011-10-15 03:14:13.195133600 -0400
+@@ -2,20 +2,18 @@
+    Copyright (C) 2003-2006, 2008-2011 Free Software Foundation, Inc.
+    Written by Bruno Haible <bruno@clisp.org>, 2003.
+ 
+-   This program is free software; you can redistribute it and/or modify it
+-   under the terms of the GNU Library General Public License as published
+-   by the Free Software Foundation; either version 2, or (at your option)
+-   any later version.
++   This program is free software: you can redistribute it and/or modify
++   it under the terms of the GNU Lesser General Public License as published by
++   the Free Software Foundation; either version 2.1 of the License, or
++   (at your option) any later version.
+ 
+    This program is distributed in the hope that it will be useful,
+    but WITHOUT ANY WARRANTY; without even the implied warranty of
+-   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
+-   Library General Public License for more details.
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
++   GNU Lesser General Public License for more details.
+ 
+-   You should have received a copy of the GNU Library General Public
+-   License along with this program; if not, write to the Free Software
+-   Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA 02110-1301,
+-   USA.  */
++   You should have received a copy of the GNU Lesser General Public License
++   along with this program.  If not, see <http://www.gnu.org/licenses/>.  */
+ 
+ 
+ /* Tell glibc's <stdio.h> to provide a prototype for getline().
+@@ -87,6 +85,19 @@
+ # define FILE_SYSTEM_PREFIX_LEN(P) 0
+ #endif
+ 
++/* Whether to enable the more costly support for relocatable libraries.
++   It allows libraries to be have been installed with a different original
++   prefix than the program.  But it is quite costly, especially on Cygwin
++   platforms, see below.  Therefore we enable it by default only on native
++   Win32 platforms.  */
++#ifndef ENABLE_COSTLY_RELOCATABLE
++# if (defined _WIN32 || defined __WIN32__) && !defined __CYGWIN__
++#  define ENABLE_COSTLY_RELOCATABLE 1
++# else
++#  define ENABLE_COSTLY_RELOCATABLE 0
++# endif
++#endif
++
+ /* Original installation prefix.  */
+ static char *orig_prefix;
+ static size_t orig_prefix_len;
+@@ -156,7 +167,7 @@
+ #endif
+ }
+ 
+-#if !defined IN_LIBRARY || (defined PIC && defined INSTALLDIR)
++#if !defined IN_LIBRARY || (defined PIC && defined INSTALLDIR && ENABLE_COSTLY_RELOCATABLE)
+ 
+ /* Convenience function:
+    Computes the current installation prefix, based on the original
+@@ -286,7 +297,7 @@
+ 
+ #endif /* !IN_LIBRARY || PIC */
+ 
+-#if defined PIC && defined INSTALLDIR
++#if defined PIC && defined INSTALLDIR && ENABLE_COSTLY_RELOCATABLE
+ 
+ /* Full pathname of shared library, or NULL.  */
+ static char *shared_library_fullname;
+@@ -332,7 +343,9 @@
+ #if (defined __linux__ && (__GLIBC__ >= 2 || defined __UCLIBC__)) || defined __CYGWIN__
+   /* Linux has /proc/self/maps. glibc 2 and uClibc have the getline()
+      function.
+-     Cygwin >= 1.5 has /proc/self/maps and the getline() function too.  */
++     Cygwin >= 1.5 has /proc/self/maps and the getline() function too.
++     But it is costly: ca. 0.3 ms on Linux, 3 ms on Cygwin 1.5, and 5 ms on
++     Cygwin 1.7.  */
+   FILE *fp;
+ 
+   /* Open the current process' maps file.  It describes one VMA per line.  */
+@@ -405,7 +418,7 @@
+ const char *
+ relocate (const char *pathname)
+ {
+-#if defined PIC && defined INSTALLDIR
++#if defined PIC && defined INSTALLDIR && ENABLE_COSTLY_RELOCATABLE
+   static int initialized;
+ 
+   /* Initialization code for a shared library.  */
+--- libiconv-1.14/libcharset/lib/relocatable.c	2011-08-07 13:48:03.000000000 -0400
++++ libiconv-1.14/libcharset/lib/relocatable.c	2011-10-15 03:14:27.878133600 -0400
+@@ -2,20 +2,18 @@
+    Copyright (C) 2003-2006, 2008-2011 Free Software Foundation, Inc.
+    Written by Bruno Haible <bruno@clisp.org>, 2003.
+ 
+-   This program is free software; you can redistribute it and/or modify it
+-   under the terms of the GNU Library General Public License as published
+-   by the Free Software Foundation; either version 2, or (at your option)
+-   any later version.
++   This program is free software: you can redistribute it and/or modify
++   it under the terms of the GNU Lesser General Public License as published by
++   the Free Software Foundation; either version 2.1 of the License, or
++   (at your option) any later version.
+ 
+    This program is distributed in the hope that it will be useful,
+    but WITHOUT ANY WARRANTY; without even the implied warranty of
+-   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
+-   Library General Public License for more details.
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
++   GNU Lesser General Public License for more details.
+ 
+-   You should have received a copy of the GNU Library General Public
+-   License along with this program; if not, write to the Free Software
+-   Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA 02110-1301,
+-   USA.  */
++   You should have received a copy of the GNU Lesser General Public License
++   along with this program.  If not, see <http://www.gnu.org/licenses/>.  */
+ 
+ 
+ /* Tell glibc's <stdio.h> to provide a prototype for getline().
+@@ -87,6 +85,19 @@
+ # define FILE_SYSTEM_PREFIX_LEN(P) 0
+ #endif
+ 
++/* Whether to enable the more costly support for relocatable libraries.
++   It allows libraries to be have been installed with a different original
++   prefix than the program.  But it is quite costly, especially on Cygwin
++   platforms, see below.  Therefore we enable it by default only on native
++   Win32 platforms.  */
++#ifndef ENABLE_COSTLY_RELOCATABLE
++# if (defined _WIN32 || defined __WIN32__) && !defined __CYGWIN__
++#  define ENABLE_COSTLY_RELOCATABLE 1
++# else
++#  define ENABLE_COSTLY_RELOCATABLE 0
++# endif
++#endif
++
+ /* Original installation prefix.  */
+ static char *orig_prefix;
+ static size_t orig_prefix_len;
+@@ -156,7 +167,7 @@
+ #endif
+ }
+ 
+-#if !defined IN_LIBRARY || (defined PIC && defined INSTALLDIR)
++#if !defined IN_LIBRARY || (defined PIC && defined INSTALLDIR && ENABLE_COSTLY_RELOCATABLE)
+ 
+ /* Convenience function:
+    Computes the current installation prefix, based on the original
+@@ -286,7 +297,7 @@
+ 
+ #endif /* !IN_LIBRARY || PIC */
+ 
+-#if defined PIC && defined INSTALLDIR
++#if defined PIC && defined INSTALLDIR && ENABLE_COSTLY_RELOCATABLE
+ 
+ /* Full pathname of shared library, or NULL.  */
+ static char *shared_library_fullname;
+@@ -332,7 +343,9 @@
+ #if (defined __linux__ && (__GLIBC__ >= 2 || defined __UCLIBC__)) || defined __CYGWIN__
+   /* Linux has /proc/self/maps. glibc 2 and uClibc have the getline()
+      function.
+-     Cygwin >= 1.5 has /proc/self/maps and the getline() function too.  */
++     Cygwin >= 1.5 has /proc/self/maps and the getline() function too.
++     But it is costly: ca. 0.3 ms on Linux, 3 ms on Cygwin 1.5, and 5 ms on
++     Cygwin 1.7.  */
+   FILE *fp;
+ 
+   /* Open the current process' maps file.  It describes one VMA per line.  */
+@@ -405,7 +418,7 @@
+ const char *
+ relocate (const char *pathname)
+ {
+-#if defined PIC && defined INSTALLDIR
++#if defined PIC && defined INSTALLDIR && ENABLE_COSTLY_RELOCATABLE
+   static int initialized;
+ 
+   /* Initialization code for a shared library.  */
+--- libiconv-1.14/srclib/relocatable.c	2011-08-07 09:42:06.000000000 -0400
++++ libiconv-1.14/srclib/relocatable.c	2011-10-15 03:14:37.739133600 -0400
+@@ -3,16 +3,16 @@
+    Written by Bruno Haible <bruno@clisp.org>, 2003.
+ 
+    This program is free software: you can redistribute it and/or modify
+-   it under the terms of the GNU General Public License as published by
+-   the Free Software Foundation; either version 3 of the License, or
++   it under the terms of the GNU Lesser General Public License as published by
++   the Free Software Foundation; either version 2.1 of the License, or
+    (at your option) any later version.
+ 
+    This program is distributed in the hope that it will be useful,
+    but WITHOUT ANY WARRANTY; without even the implied warranty of
+    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+-   GNU General Public License for more details.
++   GNU Lesser General Public License for more details.
+ 
+-   You should have received a copy of the GNU General Public License
++   You should have received a copy of the GNU Lesser General Public License
+    along with this program.  If not, see <http://www.gnu.org/licenses/>.  */
+ 
+ 
+@@ -85,6 +85,19 @@
+ # define FILE_SYSTEM_PREFIX_LEN(P) 0
+ #endif
+ 
++/* Whether to enable the more costly support for relocatable libraries.
++   It allows libraries to be have been installed with a different original
++   prefix than the program.  But it is quite costly, especially on Cygwin
++   platforms, see below.  Therefore we enable it by default only on native
++   Win32 platforms.  */
++#ifndef ENABLE_COSTLY_RELOCATABLE
++# if (defined _WIN32 || defined __WIN32__) && !defined __CYGWIN__
++#  define ENABLE_COSTLY_RELOCATABLE 1
++# else
++#  define ENABLE_COSTLY_RELOCATABLE 0
++# endif
++#endif
++
+ /* Original installation prefix.  */
+ static char *orig_prefix;
+ static size_t orig_prefix_len;
+@@ -154,7 +167,7 @@
+ #endif
+ }
+ 
+-#if !defined IN_LIBRARY || (defined PIC && defined INSTALLDIR)
++#if !defined IN_LIBRARY || (defined PIC && defined INSTALLDIR && ENABLE_COSTLY_RELOCATABLE)
+ 
+ /* Convenience function:
+    Computes the current installation prefix, based on the original
+@@ -284,7 +297,7 @@
+ 
+ #endif /* !IN_LIBRARY || PIC */
+ 
+-#if defined PIC && defined INSTALLDIR
++#if defined PIC && defined INSTALLDIR && ENABLE_COSTLY_RELOCATABLE
+ 
+ /* Full pathname of shared library, or NULL.  */
+ static char *shared_library_fullname;
+@@ -330,7 +343,9 @@
+ #if (defined __linux__ && (__GLIBC__ >= 2 || defined __UCLIBC__)) || defined __CYGWIN__
+   /* Linux has /proc/self/maps. glibc 2 and uClibc have the getline()
+      function.
+-     Cygwin >= 1.5 has /proc/self/maps and the getline() function too.  */
++     Cygwin >= 1.5 has /proc/self/maps and the getline() function too.
++     But it is costly: ca. 0.3 ms on Linux, 3 ms on Cygwin 1.5, and 5 ms on
++     Cygwin 1.7.  */
+   FILE *fp;
+ 
+   /* Open the current process' maps file.  It describes one VMA per line.  */
+@@ -403,7 +418,7 @@
+ const char *
+ relocate (const char *pathname)
+ {
+-#if defined PIC && defined INSTALLDIR
++#if defined PIC && defined INSTALLDIR && ENABLE_COSTLY_RELOCATABLE
+   static int initialized;
+ 
+   /* Initialization code for a shared library.  */
+--- libiconv-1.14/srcm4/gnulib-comp.m4	2011-08-07 09:42:12.000000000 -0400
++++ libiconv-1.14/srcm4/gnulib-comp.m4	2011-08-30 02:40:45.597317000 -0400
+@@ -164,6 +164,7 @@ gl_UNISTD_MODULE_INDICATOR([readlink])
+ gl_RELOCATABLE([$gl_source_base])
+ if test $RELOCATABLE = yes; then
+   AC_LIBOBJ([progreloc])
++  AC_LIBOBJ([relocatable])
+ fi
+ gl_FUNC_READLINK_SEPARATE
+ gl_CANONICALIZE_LGPL_SEPARATE
diff --git a/pkgs/development/libraries/libiconv/libiconv-1.14-wchar.patch b/pkgs/development/libraries/libiconv/libiconv-1.14-wchar.patch
new file mode 100644
index 000000000000..0e4ddd931bb0
--- /dev/null
+++ b/pkgs/development/libraries/libiconv/libiconv-1.14-wchar.patch
@@ -0,0 +1,102 @@
+--- libiconv-1.14/libcharset/lib/localcharset.c	2011-02-28 17:43:35.000000000 -0500
++++ libiconv-1.14/libcharset/lib/localcharset.c	2011-08-28 00:16:57.238000000 -0400
+@@ -54,10 +54,6 @@
+ #   include <locale.h>
+ #  endif
+ # endif
+-# ifdef __CYGWIN__
+-#  define WIN32_LEAN_AND_MEAN
+-#  include <windows.h>
+-# endif
+ #elif defined WIN32_NATIVE
+ # define WIN32_LEAN_AND_MEAN
+ # include <windows.h>
+@@ -124,7 +120,7 @@
+   cp = charset_aliases;
+   if (cp == NULL)
+     {
+-#if !(defined DARWIN7 || defined VMS || defined WIN32_NATIVE || defined __CYGWIN__)
++#if !(defined DARWIN7 || defined VMS || defined WIN32_NATIVE)
+       const char *dir;
+       const char *base = "charset.alias";
+       char *file_name;
+@@ -309,7 +305,7 @@
+            "DECKOREAN" "\0" "EUC-KR" "\0";
+ # endif
+ 
+-# if defined WIN32_NATIVE || defined __CYGWIN__
++# if defined WIN32_NATIVE
+       /* To avoid the troubles of installing a separate file in the same
+          directory as the DLL and of retrieving the DLL's directory at
+          runtime, simply inline the aliases here.  */
+@@ -365,64 +361,12 @@
+ 
+ # if HAVE_LANGINFO_CODESET
+ 
+-  /* Most systems support nl_langinfo (CODESET) nowadays.  */
+-  codeset = nl_langinfo (CODESET);
+-
+-#  ifdef __CYGWIN__
+-  /* Cygwin < 1.7 does not have locales.  nl_langinfo (CODESET) always
+-     returns "US-ASCII".  Return the suffix of the locale name from the
+-     environment variables (if present) or the codepage as a number.  */
+-  if (codeset != NULL && strcmp (codeset, "US-ASCII") == 0)
+-    {
+-      const char *locale;
+-      static char buf[2 + 10 + 1];
+-
+-      locale = getenv ("LC_ALL");
+-      if (locale == NULL || locale[0] == '\0')
+-        {
+-          locale = getenv ("LC_CTYPE");
+-          if (locale == NULL || locale[0] == '\0')
+-            locale = getenv ("LANG");
+-        }
+-      if (locale != NULL && locale[0] != '\0')
+-        {
+-          /* If the locale name contains an encoding after the dot, return
+-             it.  */
+-          const char *dot = strchr (locale, '.');
+-
+-          if (dot != NULL)
+-            {
+-              const char *modifier;
+-
+-              dot++;
+-              /* Look for the possible @... trailer and remove it, if any.  */
+-              modifier = strchr (dot, '@');
+-              if (modifier == NULL)
+-                return dot;
+-              if (modifier - dot < sizeof (buf))
+-                {
+-                  memcpy (buf, dot, modifier - dot);
+-                  buf [modifier - dot] = '\0';
+-                  return buf;
+-                }
+-            }
+-        }
+-
+-      /* Woe32 has a function returning the locale's codepage as a number:
+-         GetACP().  This encoding is used by Cygwin, unless the user has set
+-         the environment variable CYGWIN=codepage:oem (which very few people
+-         do).
+-         Output directed to console windows needs to be converted (to
+-         GetOEMCP() if the console is using a raster font, or to
+-         GetConsoleOutputCP() if it is using a TrueType font).  Cygwin does
+-         this conversion transparently (see winsup/cygwin/fhandler_console.cc),
+-         converting to GetConsoleOutputCP().  This leads to correct results,
+-         except when SetConsoleOutputCP has been called and a raster font is
+-         in use.  */
+-      sprintf (buf, "CP%u", GetACP ());
+-      codeset = buf;
+-    }
+-#  endif
++  /* Most systems support nl_langinfo (CODESET) nowadays.
++     POSIX allows that the returned pointer may point to a static area that
++     may be overwritten by subsequent calls to setlocale or nl_langinfo. */
++  static char codeset_buf[64];
++  codeset_buf[0] = '\0';
++  codeset = strncat (codeset_buf, nl_langinfo (CODESET), sizeof (codeset_buf));
+ 
+ # else
+ 
diff --git a/pkgs/development/tools/misc/help2man/1.40.4-cygwin-nls.patch b/pkgs/development/tools/misc/help2man/1.40.4-cygwin-nls.patch
new file mode 100644
index 000000000000..20b99998154d
--- /dev/null
+++ b/pkgs/development/tools/misc/help2man/1.40.4-cygwin-nls.patch
@@ -0,0 +1,165 @@
+LD_PRELOAD by itself only works with Cygwin builtin functions, but
+textdomain() and friends come from libintl.  In order to override
+those functions, we have to "replace" cygintl-?.dll since functions are
+bound to a DLL name at link time.  Our replacement will be used since
+it is loaded first by LD_PRELOAD.
+
+But as we are making this *the* libintl, we need to provide 
+pass-throughs for the other functions which we're not overriding,
+otherwise Locale::gettext won't load (not to mention the program
+that we're trying to help2man).
+
+--- help2man-1.46.5/Makefile.in	2014-10-09 13:03:01.000000000 +0200
++++ help2man-1.46.5/Makefile.in	2015-05-12 14:46:52.995521900 +0200
+@@ -76,7 +76,8 @@
+        fi
+
+ install_preload: install_dirs preload
+-	$(INSTALL_PROGRAM) $(preload).so $(DESTDIR)$(pkglibdir)
++	$(INSTALL_PROGRAM) lib/cygintl-8.dll $(DESTDIR)$(pkglibdir)
++	ln -sf cygintl-8.dll $(DESTDIR)$(pkglibdir)/$(preload).so
+
+ install_l10n: install_dirs msg_l10n man_l10n info_l10n
+        set -e; \
+@@ -144,7 +146,9 @@
+
+ preload: $(preload).so
+ $(preload).so: $(srcdir)/$(preload).c
+-	$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) -o $@ -fPIC -shared $? $(LIBS)
++	mkdir -p lib
++	$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) -o lib/cygintl-8.dll -shared $? $(LIBS)
++	ln -sf lib/cygintl-8.dll $@
+
+ man: $(target).1
+ $(target).1: $(srcdir)/$(target).PL $(srcdir)/$(target).h2m.PL
+--- help2man-1.46.5/bindtextdomain.c	2009-11-13 00:01:34.000000000 -0600
++++ help2man-1.46.5/bindtextdomain.c	2011-12-29 00:24:33.608078600 -0600
+@@ -27,12 +27,34 @@ static char *(*r_textdomain)(char const
+ static char *(*r_bindtextdomain)(char const *, char const *) = 0;
+ static char *(*r_bind_textdomain_codeset)(char const *, char const *) = 0;
+ 
++#ifdef __CYGWIN__
++static void *RTLD_NEXT = 0;
++static char *(*r_gettext)(const char *) = 0;
++static char *(*r_dgettext)(const char *, const char *) = 0;
++static char *(*r_dcgettext)(const char *, const char *, int) = 0;
++static char *(*r_ngettext)(const char *, const char *, unsigned long int) = 0;
++static char *(*r_dngettext)(const char *, const char *, const char *,
++                            unsigned long int) = 0;
++static char *(*r_dcngettext)(const char *, const char *, const char *,
++                             unsigned long int, int) = 0;
++static char *(*r_setlocale)(int, const char *) = 0;
++
++#define SYM(sym) libintl_ ## sym
++#else
++#define SYM(sym) sym
++#endif
++
+ void setup()
+ {
+     static int done = 0;
+     if (done++)
+         return;
+ 
++#ifdef __CYGWIN__
++    if (!(RTLD_NEXT = dlopen("/usr/bin/cygintl-8.dll", RTLD_LAZY)))
++        die("libintl8 not found");
++#endif
++
+     if (!(e_textdomain = getenv("TEXTDOMAIN")))
+ 	die("TEXTDOMAIN not set");
+ 
+@@ -48,9 +70,19 @@ void setup()
+     if (!(r_bind_textdomain_codeset = dlsym(RTLD_NEXT,
+     					    "bind_textdomain_codeset")))
+ 	die("can't find symbol \"bind_textdomain_codeset\"");
++
++#ifdef __CYGWIN__
++    r_gettext = dlsym(RTLD_NEXT, "libintl_gettext");
++    r_dgettext = dlsym(RTLD_NEXT, "libintl_dgettext");
++    r_dcgettext = dlsym(RTLD_NEXT, "libintl_dcgettext");
++    r_ngettext = dlsym(RTLD_NEXT, "libintl_ngettext");
++    r_dngettext = dlsym(RTLD_NEXT, "libintl_dngettext");
++    r_dcngettext = dlsym(RTLD_NEXT, "libintl_dcngettext");
++    r_setlocale = dlsym(RTLD_NEXT, "libintl_setlocale");
++#endif
+ }
+ 
+-char *textdomain(char const *domainname)
++char *SYM(textdomain)(char const *domainname)
+ {
+     char *r;
+     setup();
+@@ -61,7 +93,7 @@ char *textdomain(char const *domainname)
+     return r;
+ }
+ 
+-char *bindtextdomain(char const *domainname, char const *dirname)
++char *SYM(bindtextdomain)(char const *domainname, char const *dirname)
+ {
+     char const *dir = dirname;
+     setup();
+@@ -71,7 +103,7 @@ char *bindtextdomain(char const *domainn
+     return r_bindtextdomain(domainname, dir);
+ }
+ 
+-char *bind_textdomain_codeset(char const *domainname, char const *codeset)
++char *SYM(bind_textdomain_codeset)(char const *domainname, char const *codeset)
+ {
+     char *r;
+     setup();
+@@ -81,3 +113,54 @@ char *bind_textdomain_codeset(char const
+ 
+     return r;
+ }
++
++#ifdef __CYGWIN__
++
++char *libintl_gettext(const char *msgid)
++{
++    setup();
++    return r_gettext(msgid);
++}
++
++char *libintl_dgettext (const char *domainname, const char *msgid)
++{
++    setup();
++    return r_dgettext(domainname, msgid);
++}
++
++char *libintl_dcgettext (const char *domainname, const char *msgid,
++                         int category)
++{
++    setup();
++    return r_dcgettext (domainname, msgid, category);
++}
++
++char *libintl_ngettext (const char *msgid1, const char *msgid2,
++                        unsigned long int n)
++{
++    setup();
++    return r_ngettext (msgid1, msgid2, n);
++}
++
++char *libintl_dngettext (const char *domainname, const char *msgid1,
++                         const char *msgid2, unsigned long int n)
++{
++    setup();
++    return r_dngettext (domainname, msgid1, msgid2, n);
++}
++
++char *libintl_dcngettext (const char *domainname,
++                          const char *msgid1, const char *msgid2,
++                          unsigned long int n, int category)
++{
++    setup();
++    return r_dcngettext (domainname, msgid1, msgid2, n, category);
++}
++
++char *libintl_setlocale (int i, const char *s)
++{
++    setup();
++    return r_setlocale (i, s);
++}
++
++#endif
diff --git a/pkgs/development/tools/misc/help2man/default.nix b/pkgs/development/tools/misc/help2man/default.nix
index 088e1574ebe1..6385140388d2 100644
--- a/pkgs/development/tools/misc/help2man/default.nix
+++ b/pkgs/development/tools/misc/help2man/default.nix
@@ -12,6 +12,10 @@ stdenv.mkDerivation rec {
 
   doCheck = false;                                # target `check' is missing
 
+  patches = stdenv.lib.optionals stdenv.isCygwin [
+    ./1.40.4-cygwin-nls.patch 
+  ];
+
   postInstall =
     '' wrapProgram "$out/bin/help2man" \
          --prefix PERL5LIB : "$(echo ${LocaleGettext}/lib/perl*/site_perl)"
diff --git a/pkgs/development/tools/parsing/flex/2.5.39.nix b/pkgs/development/tools/parsing/flex/2.5.39.nix
index f12f89f6e24c..93d54803e7c7 100644
--- a/pkgs/development/tools/parsing/flex/2.5.39.nix
+++ b/pkgs/development/tools/parsing/flex/2.5.39.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
 
   propagatedNativeBuildInputs = [ m4 ];
 
-  postConfigure = stdenv.lib.optionalString stdenv.isDarwin ''
+  postConfigure = stdenv.lib.optionalString (stdenv.isDarwin || stdenv.isCygwin) ''
     sed -i Makefile -e 's/-no-undefined//;'
   '';
 
diff --git a/pkgs/tools/typesetting/tex/tetex/default.nix b/pkgs/tools/typesetting/tex/tetex/default.nix
index 79f768a086d8..7b941e4eda2c 100644
--- a/pkgs/tools/typesetting/tex/tetex/default.nix
+++ b/pkgs/tools/typesetting/tex/tetex/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, flex, bison, zlib, libpng, ncurses, ed }:
+{ stdenv, fetchurl, flex, bison, zlib, libpng, ncurses, ed, automake }:
 
 stdenv.mkDerivation {
   name = "tetex-3.0";
@@ -22,6 +22,10 @@ stdenv.mkDerivation {
 
   patches = [ ./environment.patch ./getline.patch ./clang.patch ];
 
+  preConfigure = stdenv.lib.optionalString stdenv.isCygwin ''
+    find ./ -name "config.guess" -exec rm {} \; -exec ln -s ${automake}/share/automake-*/config.guess {} \;
+  '';
+
   setupHook = ./setup-hook.sh;
 
   configureFlags =
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 56bffa0bc51b..e8d1ee6c5287 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -5184,8 +5184,8 @@ let self = _self // overrides; _self = with self; {
 
   LocaleGettext = buildPerlPackage {
     name = "LocaleGettext-1.05";
-    buildInputs = stdenv.lib.optional stdenv.isDarwin pkgs.gettext;
-    NIX_CFLAGS_LINK = if stdenv.isDarwin then "-lintl" else null;
+    buildInputs = stdenv.lib.optional (stdenv.isDarwin || stdenv.isCygwin) pkgs.gettext;
+    NIX_CFLAGS_LINK = if (stdenv.isDarwin || stdenv.isCygwin) then "-lintl" else null;
     src = fetchurl {
       url = mirror://cpan/authors/id/P/PV/PVANDRY/gettext-1.05.tar.gz;
       sha256 = "15262a00vx714szpx8p2z52wxkz46xp7acl72znwjydyq4ypydi7";
@@ -10673,6 +10673,9 @@ let self = _self // overrides; _self = with self; {
       url = mirror://cpan/authors/id/T/TO/TODDR/XML-Parser-2.41.tar.gz;
       sha256 = "1sadi505g5qmxr36lgcbrcrqh3a5gcdg32b405gnr8k54b6rg0dl";
     };
+    patchPhase = ''
+      sed -i"" -e "s@my \$compiler = File::Spec->catfile(\$path, \$cc\[0\]) \. \$Config{_exe};@my \$compiler = File::Spec->catfile(\$path, \$cc\[0\]) \. (\$^O eq 'cygwin' ? \"\" : \$Config{_exe});@" inc/Devel/CheckLib.pm
+    '';
     makeMakerFlags = "EXPATLIBPATH=${pkgs.expat}/lib EXPATINCPATH=${pkgs.expat}/include";
   };
 
