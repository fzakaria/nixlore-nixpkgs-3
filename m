From: "Marko Durkovic" <marko@miding.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/41] cygwin: libiconv and gettext for x86_64
Date: Tue, 26 May 2015 10:35:04 +0000
Message-ID: <8003.patch.5def9b014f8b@nixpkgs.nixlore.dev>
In-Reply-To: <8003@nixpkgs.nixlore.dev>
References: <8003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8003/commits/5def9b014f8b53b42712d4531b44aecfc61b907f
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/gettext/default.nix |  12 +-
 .../libraries/libiconv/default.nix            |   6 +-
 .../libiconv/libiconv-1.13.1-2.reloc.patch    | 418 ++++++++++++++++++
 .../libiconv/libiconv-1.13.1-2.src.patch      | 147 ++++++
 .../libiconv/libiconv-1.13.1-2.wchar.patch    | 125 ++++++
 5 files changed, 702 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/libraries/libiconv/libiconv-1.13.1-2.reloc.patch
 create mode 100644 pkgs/development/libraries/libiconv/libiconv-1.13.1-2.src.patch
 create mode 100644 pkgs/development/libraries/libiconv/libiconv-1.13.1-2.wchar.patch

diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index da620a9f31e6..fe72b9178c94 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -10,15 +10,15 @@ stdenv.mkDerivation (rec {
 
   LDFLAGS = if stdenv.isSunOS then "-lm -lmd -lmp -luutil -lnvpair -lnsl -lidmap -lavl -lsec" else "";
 
-  # CYGWINTODO
-
   configureFlags = [ "--disable-csharp" "--with-xz" ]
      ++ (stdenv.lib.optionals stdenv.isCygwin
-          [ # We have a static libiconv, so we can only build the static lib.
-            "--disable-shared" "--enable-static"
-
+          [ "--disable-java"
+            "--disable-native-java"
             # Share the cache among the various `configure' runs.
             "--config-cache"
+            "--with-included-gettext"
+            "--with-included-glib"
+            "--with-included-libcroco"
           ]);
 
   # On cross building, gettext supposes that the wchar.h from libc
@@ -30,6 +30,8 @@ stdenv.mkDerivation (rec {
       echo gl_cv_func_wcwidth_works=yes > cachefile
       configureFlags="$configureFlags --cache-file=`pwd`/cachefile"
     fi
+  '' + stdenv.lib.optionalString stdenv.isCygwin ''
+    sed-i -e "s/\(am_libgettextlib_la_OBJECTS = \)error.lo/\\1/" gettext-tools/gnulib-lib/Makefile.in
   '';
 
   buildInputs = [ xz ] ++ stdenv.lib.optional (!stdenv.isLinux) libiconv;
diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
index 512b045b5e85..c87ac6a072e9 100644
--- a/pkgs/development/libraries/libiconv/default.nix
+++ b/pkgs/development/libraries/libiconv/default.nix
@@ -10,7 +10,11 @@ stdenv.mkDerivation rec {
     sha256 = "04q6lgl3kglmmhw59igq1n7v3rp1rpkypl366cy1k1yn2znlvckj";
   };
 
-  # CYGWINTODO
+  patches = stdenv.lib.optionals stdenv.isCygwin [
+    ./libiconv-1.13.1-2.reloc.patch
+    ./libiconv-1.13.1-2.src.patch
+    ./libiconv-1.13.1-2.wchar.patch
+  ];
 
   # On Cygwin, Libtool produces a `.dll.a', which is not a "real" DLL
   # (Windows' linker would need to be used somehow to produce an actual
diff --git a/pkgs/development/libraries/libiconv/libiconv-1.13.1-2.reloc.patch b/pkgs/development/libraries/libiconv/libiconv-1.13.1-2.reloc.patch
new file mode 100644
index 000000000000..db4d01d055b6
--- /dev/null
+++ b/pkgs/development/libraries/libiconv/libiconv-1.13.1-2.reloc.patch
@@ -0,0 +1,418 @@
+diff -urN old//libiconv-1.13.1/lib/relocatable.c new//libiconv-1.13.1/lib/relocatable.c
+--- old/lib/relocatable.c	2009-06-21 07:17:33.000000000 -0400
++++ new/lib/relocatable.c	2011-01-27 21:36:15.149000000 -0500
+@@ -43,7 +43,7 @@
+ # include "xalloc.h"
+ #endif
+ 
+-#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__
++#if defined _WIN32 || defined __WIN32__
+ # define WIN32_LEAN_AND_MEAN
+ # include <windows.h>
+ #endif
+@@ -70,8 +70,8 @@
+    ISSLASH(C)           tests whether C is a directory separator character.
+    IS_PATH_WITH_DIR(P)  tests whether P contains a directory specification.
+  */
+-#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__ || defined __EMX__ || defined __DJGPP__
+-  /* Win32, Cygwin, OS/2, DOS */
++#if defined _WIN32 || defined __WIN32__ || defined __EMX__ || defined __DJGPP__
++  /* Win32, OS/2, DOS */
+ # define ISSLASH(C) ((C) == '/' || (C) == '\\')
+ # define HAS_DEVICE(P) \
+     ((((P)[0] >= 'A' && (P)[0] <= 'Z') || ((P)[0] >= 'a' && (P)[0] <= 'z')) \
+@@ -80,7 +80,7 @@
+     (strchr (P, '/') != NULL || strchr (P, '\\') != NULL || HAS_DEVICE (P))
+ # define FILE_SYSTEM_PREFIX_LEN(P) (HAS_DEVICE (P) ? 2 : 0)
+ #else
+-  /* Unix */
++  /* Unix, Cygwin */
+ # define ISSLASH(C) ((C) == '/')
+ # define IS_PATH_WITH_DIR(P) (strchr (P, '/') != NULL)
+ # define FILE_SYSTEM_PREFIX_LEN(P) 0
+@@ -281,7 +281,7 @@
+ /* Full pathname of shared library, or NULL.  */
+ static char *shared_library_fullname;
+ 
+-#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__
++#if defined _WIN32 || defined __WIN32__
+ 
+ /* Determine the full pathname of the shared library when it is loaded.  */
+ 
+@@ -303,37 +303,20 @@
+ 	/* Shouldn't happen.  */
+ 	return FALSE;
+ 
+-      {
+-#if defined __CYGWIN__
+-	/* On Cygwin, we need to convert paths coming from Win32 system calls
+-	   to the Unix-like slashified notation.  */
+-	static char location_as_posix_path[2 * MAX_PATH];
+-	/* There's no error return defined for cygwin_conv_to_posix_path.
+-	   See cygwin-api/func-cygwin-conv-to-posix-path.html.
+-	   Does it overflow the buffer of expected size MAX_PATH or does it
+-	   truncate the path?  I don't know.  Let's catch both.  */
+-	cygwin_conv_to_posix_path (location, location_as_posix_path);
+-	location_as_posix_path[MAX_PATH - 1] = '\0';
+-	if (strlen (location_as_posix_path) >= MAX_PATH - 1)
+-	  /* A sign of buffer overflow or path truncation.  */
+-	  return FALSE;
+-	shared_library_fullname = strdup (location_as_posix_path);
+-#else
+-	shared_library_fullname = strdup (location);
+-#endif
+-      }
++      shared_library_fullname = strdup (location);
+     }
+ 
+   return TRUE;
+ }
+ 
+-#else /* Unix except Cygwin */
++#else /* Unix or Cygwin */
+ 
+ static void
+ find_shared_library_fullname ()
+ {
+-#if defined __linux__ && __GLIBC__ >= 2
+-  /* Linux has /proc/self/maps. glibc 2 has the getline() function.  */
++#if (defined __linux__ && __GLIBC__ >= 2) || defined __CYGWIN__
++  /* Linux has /proc/self/maps. glibc 2 has the getline() function.
++     Cygwin as well.  */
+   FILE *fp;
+ 
+   /* Open the current process' maps file.  It describes one VMA per line.  */
+@@ -378,7 +361,7 @@
+ #endif
+ }
+ 
+-#endif /* (WIN32 or Cygwin) / (Unix except Cygwin) */
++#endif /* WIN32 / (Unix or Cygwin) */
+ 
+ /* Return the full pathname of the current shared library.
+    Return NULL if unknown.
+@@ -386,7 +369,7 @@
+ static char *
+ get_shared_library_fullname ()
+ {
+-#if !(defined _WIN32 || defined __WIN32__ || defined __CYGWIN__)
++#if !(defined _WIN32 || defined __WIN32__)
+   static bool tried_find_shared_library_fullname;
+   if (!tried_find_shared_library_fullname)
+     {
+diff -urN old//libiconv-1.13.1/libcharset/lib/relocatable.c new//libiconv-1.13.1/libcharset/lib/relocatable.c
+--- old/libcharset/lib/relocatable.c	2009-06-21 07:17:33.000000000 -0400
++++ new/libcharset/lib/relocatable.c	2011-01-27 21:37:44.462000000 -0500
+@@ -43,7 +43,7 @@
+ # include "xalloc.h"
+ #endif
+ 
+-#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__
++#if defined _WIN32 || defined __WIN32__
+ # define WIN32_LEAN_AND_MEAN
+ # include <windows.h>
+ #endif
+@@ -70,8 +70,8 @@
+    ISSLASH(C)           tests whether C is a directory separator character.
+    IS_PATH_WITH_DIR(P)  tests whether P contains a directory specification.
+  */
+-#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__ || defined __EMX__ || defined __DJGPP__
+-  /* Win32, Cygwin, OS/2, DOS */
++#if defined _WIN32 || defined __WIN32__ || defined __EMX__ || defined __DJGPP__
++  /* Win32, OS/2, DOS */
+ # define ISSLASH(C) ((C) == '/' || (C) == '\\')
+ # define HAS_DEVICE(P) \
+     ((((P)[0] >= 'A' && (P)[0] <= 'Z') || ((P)[0] >= 'a' && (P)[0] <= 'z')) \
+@@ -80,7 +80,7 @@
+     (strchr (P, '/') != NULL || strchr (P, '\\') != NULL || HAS_DEVICE (P))
+ # define FILE_SYSTEM_PREFIX_LEN(P) (HAS_DEVICE (P) ? 2 : 0)
+ #else
+-  /* Unix */
++  /* Unix, Cygwin */
+ # define ISSLASH(C) ((C) == '/')
+ # define IS_PATH_WITH_DIR(P) (strchr (P, '/') != NULL)
+ # define FILE_SYSTEM_PREFIX_LEN(P) 0
+@@ -290,7 +290,7 @@
+ /* Full pathname of shared library, or NULL.  */
+ static char *shared_library_fullname;
+ 
+-#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__
++#if defined _WIN32 || defined __WIN32__
+ 
+ /* Determine the full pathname of the shared library when it is loaded.  */
+ 
+@@ -312,37 +312,20 @@
+ 	/* Shouldn't happen.  */
+ 	return FALSE;
+ 
+-      {
+-#if defined __CYGWIN__
+-	/* On Cygwin, we need to convert paths coming from Win32 system calls
+-	   to the Unix-like slashified notation.  */
+-	static char location_as_posix_path[2 * MAX_PATH];
+-	/* There's no error return defined for cygwin_conv_to_posix_path.
+-	   See cygwin-api/func-cygwin-conv-to-posix-path.html.
+-	   Does it overflow the buffer of expected size MAX_PATH or does it
+-	   truncate the path?  I don't know.  Let's catch both.  */
+-	cygwin_conv_to_posix_path (location, location_as_posix_path);
+-	location_as_posix_path[MAX_PATH - 1] = '\0';
+-	if (strlen (location_as_posix_path) >= MAX_PATH - 1)
+-	  /* A sign of buffer overflow or path truncation.  */
+-	  return FALSE;
+-	shared_library_fullname = strdup (location_as_posix_path);
+-#else
+-	shared_library_fullname = strdup (location);
+-#endif
+-      }
++      shared_library_fullname = strdup (location);
+     }
+ 
+   return TRUE;
+ }
+ 
+-#else /* Unix except Cygwin */
++#else /* Unix or Cygwin */
+ 
+ static void
+ find_shared_library_fullname ()
+ {
+-#if defined __linux__ && __GLIBC__ >= 2
+-  /* Linux has /proc/self/maps. glibc 2 has the getline() function.  */
++#if (defined __linux__ && __GLIBC__ >= 2) || defined __CYGWIN__
++  /* Linux has /proc/self/maps. glibc 2 has the getline() function.
++     Cygwin as well.  */
+   FILE *fp;
+ 
+   /* Open the current process' maps file.  It describes one VMA per line.  */
+@@ -387,7 +370,7 @@
+ #endif
+ }
+ 
+-#endif /* (WIN32 or Cygwin) / (Unix except Cygwin) */
++#endif /* WIN32 / (Unix or Cygwin) */
+ 
+ /* Return the full pathname of the current shared library.
+    Return NULL if unknown.
+@@ -395,7 +378,7 @@
+ static char *
+ get_shared_library_fullname ()
+ {
+-#if !(defined _WIN32 || defined __WIN32__ || defined __CYGWIN__)
++#if !(defined _WIN32 || defined __WIN32__)
+   static bool tried_find_shared_library_fullname;
+   if (!tried_find_shared_library_fullname)
+     {
+diff -urN old/srclib/progreloc.c new/srclib/progreloc.c
+--- old/srclib/progreloc.c	2009-06-21 07:31:08.000000000 -0400
++++ new/srclib/progreloc.c	2011-01-27 21:32:15.012000000 -0500
+@@ -38,7 +38,7 @@
+ # define WIN32_NATIVE
+ #endif
+ 
+-#if defined WIN32_NATIVE || defined __CYGWIN__
++#if defined WIN32_NATIVE
+ # define WIN32_LEAN_AND_MEAN
+ # include <windows.h>
+ #endif
+@@ -64,8 +64,8 @@
+    ISSLASH(C)           tests whether C is a directory separator character.
+    IS_PATH_WITH_DIR(P)  tests whether P contains a directory specification.
+  */
+-#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__ || defined __EMX__ || defined __DJGPP__
+-  /* Win32, Cygwin, OS/2, DOS */
++#if defined _WIN32 || defined __WIN32__ || defined __EMX__ || defined __DJGPP__
++  /* Win32, OS/2, DOS */
+ # define ISSLASH(C) ((C) == '/' || (C) == '\\')
+ # define HAS_DEVICE(P) \
+     ((((P)[0] >= 'A' && (P)[0] <= 'Z') || ((P)[0] >= 'a' && (P)[0] <= 'z')) \
+@@ -74,7 +74,7 @@
+     (strchr (P, '/') != NULL || strchr (P, '\\') != NULL || HAS_DEVICE (P))
+ # define FILE_SYSTEM_PREFIX_LEN(P) (HAS_DEVICE (P) ? 2 : 0)
+ #else
+-  /* Unix */
++  /* Unix, Cygwin */
+ # define ISSLASH(C) ((C) == '/')
+ # define IS_PATH_WITH_DIR(P) (strchr (P, '/') != NULL)
+ # define FILE_SYSTEM_PREFIX_LEN(P) 0
+@@ -90,7 +90,7 @@
+ 
+ #if ENABLE_RELOCATABLE
+ 
+-#ifdef __linux__
++#if defined __linux__ || defined __CYGWIN__
+ /* File descriptor of the executable.
+    (Only used to verify that we find the correct executable.)  */
+ static int executable_fd = -1;
+@@ -100,12 +100,12 @@
+ static bool
+ maybe_executable (const char *filename)
+ {
+-  /* Woe32 lacks the access() function, but Cygwin doesn't.  */
+-#if !(defined WIN32_NATIVE && !defined __CYGWIN__)
++  /* Woe32 lacks the access() function.  */
++#ifndef WIN32_NATIVE
+   if (access (filename, X_OK) < 0)
+     return false;
+ 
+-#ifdef __linux__
++#if defined __linux__ || defined __CYGWIN__
+   if (executable_fd >= 0)
+     {
+       /* If we already have an executable_fd, check that filename points to
+@@ -136,7 +136,7 @@
+ static char *
+ find_executable (const char *argv0)
+ {
+-#if defined WIN32_NATIVE || defined __CYGWIN__
++#if defined WIN32_NATIVE
+   char location[MAX_PATH];
+   int length = GetModuleFileName (NULL, location, sizeof (location));
+   if (length < 0)
+@@ -144,36 +144,15 @@
+   if (!IS_PATH_WITH_DIR (location))
+     /* Shouldn't happen.  */
+     return NULL;
+-  {
+-#if defined __CYGWIN__
+-    /* cygwin-1.5.13 (2005-03-01) or newer would also allow a Linux-like
+-       implementation: readlink of "/proc/self/exe".  But using the
+-       result of the Win32 system call is simpler and is consistent with the
+-       code in relocatable.c.  */
+-    /* On Cygwin, we need to convert paths coming from Win32 system calls
+-       to the Unix-like slashified notation.  */
+-    static char location_as_posix_path[2 * MAX_PATH];
+-    /* There's no error return defined for cygwin_conv_to_posix_path.
+-       See cygwin-api/func-cygwin-conv-to-posix-path.html.
+-       Does it overflow the buffer of expected size MAX_PATH or does it
+-       truncate the path?  I don't know.  Let's catch both.  */
+-    cygwin_conv_to_posix_path (location, location_as_posix_path);
+-    location_as_posix_path[MAX_PATH - 1] = '\0';
+-    if (strlen (location_as_posix_path) >= MAX_PATH - 1)
+-      /* A sign of buffer overflow or path truncation.  */
+-      return NULL;
+-    /* Call canonicalize_file_name, because Cygwin supports symbolic links.  */
+-    return canonicalize_file_name (location_as_posix_path);
+-#else
+-    return xstrdup (location);
+-#endif
+-  }
+-#else /* Unix && !Cygwin */
+-#ifdef __linux__
+-  /* The executable is accessible as /proc/<pid>/exe.  In newer Linux
+-     versions, also as /proc/self/exe.  Linux >= 2.1 provides a symlink
+-     to the true pathname; older Linux versions give only device and ino,
+-     enclosed in brackets, which we cannot use here.  */
++
++  return xstrdup (location);
++
++#else /* Unix or Cygwin */
++#if defined __linux__ || defined __CYGWIN__
++  /* The executable is accessible as /proc/<pid>/exe.  In Cygwin and in
++     newer Linux versions, also as /proc/self/exe.  Linux >= 2.1 provides
++     a symlink to the true pathname; older Linux versions give only device
++     and ino, enclosed in brackets, which we cannot use here.  */
+   {
+     char *link;
+ 
+diff -urN old/srclib/relocatable.c new/srclib/relocatable.c
+--- old/srclib/relocatable.c	2009-06-21 07:31:08.000000000 -0400
++++ new/srclib/relocatable.c	2011-01-27 21:34:51.320000000 -0500
+@@ -43,7 +43,7 @@
+ # include "xalloc.h"
+ #endif
+ 
+-#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__
++#if defined _WIN32 || defined __WIN32__
+ # define WIN32_LEAN_AND_MEAN
+ # include <windows.h>
+ #endif
+@@ -70,8 +70,8 @@
+    ISSLASH(C)           tests whether C is a directory separator character.
+    IS_PATH_WITH_DIR(P)  tests whether P contains a directory specification.
+  */
+-#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__ || defined __EMX__ || defined __DJGPP__
+-  /* Win32, Cygwin, OS/2, DOS */
++#if defined _WIN32 || defined __WIN32__ || defined __EMX__ || defined __DJGPP__
++  /* Win32, OS/2, DOS */
+ # define ISSLASH(C) ((C) == '/' || (C) == '\\')
+ # define HAS_DEVICE(P) \
+     ((((P)[0] >= 'A' && (P)[0] <= 'Z') || ((P)[0] >= 'a' && (P)[0] <= 'z')) \
+@@ -80,7 +80,7 @@
+     (strchr (P, '/') != NULL || strchr (P, '\\') != NULL || HAS_DEVICE (P))
+ # define FILE_SYSTEM_PREFIX_LEN(P) (HAS_DEVICE (P) ? 2 : 0)
+ #else
+-  /* Unix */
++  /* Unix, Cygwin */
+ # define ISSLASH(C) ((C) == '/')
+ # define IS_PATH_WITH_DIR(P) (strchr (P, '/') != NULL)
+ # define FILE_SYSTEM_PREFIX_LEN(P) 0
+@@ -290,7 +290,7 @@
+ /* Full pathname of shared library, or NULL.  */
+ static char *shared_library_fullname;
+ 
+-#if defined _WIN32 || defined __WIN32__ || defined __CYGWIN__
++#if defined _WIN32 || defined __WIN32__
+ 
+ /* Determine the full pathname of the shared library when it is loaded.  */
+ 
+@@ -312,37 +312,20 @@
+ 	/* Shouldn't happen.  */
+ 	return FALSE;
+ 
+-      {
+-#if defined __CYGWIN__
+-	/* On Cygwin, we need to convert paths coming from Win32 system calls
+-	   to the Unix-like slashified notation.  */
+-	static char location_as_posix_path[2 * MAX_PATH];
+-	/* There's no error return defined for cygwin_conv_to_posix_path.
+-	   See cygwin-api/func-cygwin-conv-to-posix-path.html.
+-	   Does it overflow the buffer of expected size MAX_PATH or does it
+-	   truncate the path?  I don't know.  Let's catch both.  */
+-	cygwin_conv_to_posix_path (location, location_as_posix_path);
+-	location_as_posix_path[MAX_PATH - 1] = '\0';
+-	if (strlen (location_as_posix_path) >= MAX_PATH - 1)
+-	  /* A sign of buffer overflow or path truncation.  */
+-	  return FALSE;
+-	shared_library_fullname = strdup (location_as_posix_path);
+-#else
+-	shared_library_fullname = strdup (location);
+-#endif
+-      }
++      shared_library_fullname = strdup (location);
+     }
+ 
+   return TRUE;
+ }
+ 
+-#else /* Unix except Cygwin */
++#else /* Unix or Cygwin */
+ 
+ static void
+ find_shared_library_fullname ()
+ {
+-#if defined __linux__ && __GLIBC__ >= 2
+-  /* Linux has /proc/self/maps. glibc 2 has the getline() function.  */
++#if (defined __linux__ && __GLIBC__ >= 2) || defined __CYGWIN__
++  /* Linux has /proc/self/maps. glibc 2 has the getline() function.
++     Cygwin as well.  */
+   FILE *fp;
+ 
+   /* Open the current process' maps file.  It describes one VMA per line.  */
+@@ -387,7 +370,7 @@
+ #endif
+ }
+ 
+-#endif /* (WIN32 or Cygwin) / (Unix except Cygwin) */
++#endif /* WIN32 / (Unix or Cygwin) */
+ 
+ /* Return the full pathname of the current shared library.
+    Return NULL if unknown.
+@@ -395,7 +378,7 @@
+ static char *
+ get_shared_library_fullname ()
+ {
+-#if !(defined _WIN32 || defined __WIN32__ || defined __CYGWIN__)
++#if !(defined _WIN32 || defined __WIN32__ )
+   static bool tried_find_shared_library_fullname;
+   if (!tried_find_shared_library_fullname)
+     {
diff --git a/pkgs/development/libraries/libiconv/libiconv-1.13.1-2.src.patch b/pkgs/development/libraries/libiconv/libiconv-1.13.1-2.src.patch
new file mode 100644
index 000000000000..7314114fb03b
--- /dev/null
+++ b/pkgs/development/libraries/libiconv/libiconv-1.13.1-2.src.patch
@@ -0,0 +1,147 @@
+--- origsrc/libiconv-1.13.1/Makefile.devel	2009-06-21 07:17:33.000000000 -0400
++++ src/Makefile.devel	2011-01-27 21:42:32.629000000 -0500
+@@ -4,8 +4,8 @@
+ 
+ SHELL = /bin/sh
+ MAKE = make
+-AUTOCONF = autoconf-2.63
+-AUTOHEADER = autoheader-2.63
++AUTOCONF = autoconf-2.68
++AUTOHEADER = autoheader-2.68
+ AUTOMAKE = automake-1.11
+ ACLOCAL = aclocal-1.11
+ GPERF = gperf
+--- origsrc/configure.ac	2009-06-30 16:48:03.000000000 -0400
++++ src/configure.ac	2011-01-27 22:37:30.932000000 -0500
+@@ -16,10 +16,11 @@ dnl License along with the GNU LIBICONV
+ dnl If not, write to the Free Software Foundation, Inc., 51 Franklin Street,
+ dnl Fifth Floor, Boston, MA 02110-1301, USA.
+ 
+-AC_PREREQ([2.60])
++AC_PREREQ([2.68])
+ AC_INIT
+ AC_CONFIG_SRCDIR([lib/iconv.c])
+ AC_CONFIG_AUX_DIR([build-aux])
++AC_CONFIG_MACRO_DIR([m4])
+ AM_INIT_AUTOMAKE([libiconv], [1.13.1])
+ AC_CONFIG_HEADERS([config.h lib/config.h])
+ AC_PROG_MAKE_SET
+@@ -133,8 +134,8 @@ AC_SUBST([USE_MBSTATE_T])
+ 
+ AC_CACHE_CHECK([whether <wchar.h> is standalone],
+   [gl_cv_header_wchar_h_standalone],
+-  [AC_COMPILE_IFELSE([[#include <wchar.h>
+-wchar_t w;]],
++  [AC_COMPILE_IFELSE([AC_LANG_SOURCE([[#include <wchar.h>
++wchar_t w;]])],
+     [gl_cv_header_wchar_h_standalone=yes],
+     [gl_cv_header_wchar_h_standalone=no])])
+ if test $gl_cv_header_wchar_h_standalone = yes; then
+--- origsrc/libcharset/Makefile.devel	2009-06-21 07:17:33.000000000 -0400
++++ src/libcharset/Makefile.devel	2011-01-27 21:42:32.665000000 -0500
+@@ -3,8 +3,8 @@
+ 
+ SHELL = /bin/sh
+ MAKE = make
+-AUTOCONF = autoconf-2.63
+-AUTOHEADER = autoheader-2.63
++AUTOCONF = autoconf-2.68
++AUTOHEADER = autoheader-2.68
+ ACLOCAL = aclocal-1.11
+ CP = cp
+ RM = rm -f
+--- origsrc/libcharset/configure.ac	2009-06-21 07:17:33.000000000 -0400
++++ src/libcharset/configure.ac	2011-01-27 21:42:32.690000000 -0500
+@@ -16,13 +16,14 @@ dnl along with the GNU CHARSET Library;
+ dnl write to the Free Software Foundation, Inc., 51 Franklin Street,
+ dnl Fifth Floor, Boston, MA 02110-1301, USA.
+ 
+-AC_PREREQ([2.13])
++AC_PREREQ([2.68])
+ 
+ PACKAGE=libcharset
+ VERSION=1.4
+ 
+ AC_INIT([lib/localcharset.c])
+ AC_CONFIG_AUX_DIR([build-aux])
++AC_CONFIG_MACRO_DIR([m4])
+ AC_CONFIG_HEADER([config.h])
+ AC_PROG_MAKE_SET
+ AC_SUBST([PACKAGE])
+--- origsrc/preload/Makefile.devel	2009-06-21 07:17:33.000000000 -0400
++++ src/preload/Makefile.devel	2011-01-27 21:42:32.715000000 -0500
+@@ -3,7 +3,7 @@
+ 
+ SHELL = /bin/sh
+ MAKE = make
+-AUTOCONF = autoconf-2.63
++AUTOCONF = autoconf-2.68
+ ACLOCAL = aclocal-1.11
+ CP = cp
+ RM = rm -f
+--- origsrc/preload/configure.ac	2009-06-21 07:17:33.000000000 -0400
++++ src/preload/configure.ac	2011-01-27 21:42:32.731000000 -0500
+@@ -16,13 +16,14 @@ dnl along with the GNU LIBICONV Library;
+ dnl write to the Free Software Foundation, Inc., 51 Franklin Street,
+ dnl Fifth Floor, Boston, MA 02110-1301, USA.
+ 
+-AC_PREREQ([2.60])
++AC_PREREQ([2.68])
+ 
+ PACKAGE=libiconv
+ VERSION=0
+ 
+ AC_INIT([configure.ac])
+ AC_CONFIG_AUX_DIR([../build-aux])
++AC_CONFIG_MACRO_DIR([../m4])
+ AC_PROG_MAKE_SET
+ AC_SUBST([PACKAGE])
+ AC_SUBST([VERSION])
+--- origsrc/srclib/xreadlink.c	2009-06-21 07:31:09.000000000 -0400
++++ src/srclib/xreadlink.c	2011-01-27 21:42:32.754000000 -0500
+@@ -38,7 +38,9 @@ char *
+ xreadlink (char const *filename)
+ {
+   char *result = areadlink (filename);
++#ifndef NO_XMALLOC
+   if (result == NULL && errno == ENOMEM)
+     xalloc_die ();
++#endif
+   return result;
+ }
+--- origsrc/srcm4/include_next.m4	2009-06-21 07:31:09.000000000 -0400
++++ src/srcm4/include_next.m4	2011-01-27 22:05:24.049000000 -0500
+@@ -68,10 +68,10 @@ EOF
+ EOF
+      gl_save_CPPFLAGS="$CPPFLAGS"
+      CPPFLAGS="$gl_save_CPPFLAGS -Iconftestd1b -Iconftestd2"
+-     AC_COMPILE_IFELSE([#include <conftest.h>],
++     AC_COMPILE_IFELSE([AC_LANG_DEFINES_PROVIDED[#include <conftest.h>]],
+        [gl_cv_have_include_next=yes],
+        [CPPFLAGS="$gl_save_CPPFLAGS -Iconftestd1a -Iconftestd2"
+-        AC_COMPILE_IFELSE([#include <conftest.h>],
++        AC_COMPILE_IFELSE([AC_LANG_DEFINES_PROVIDED[#include <conftest.h>]],
+           [gl_cv_have_include_next=buggy],
+           [gl_cv_have_include_next=no])
+        ])
+@@ -185,3 +185,7 @@ AC_DEFUN([gl_CHECK_NEXT_HEADERS],
+        [$gl_next_as_first_directive])
+      AS_VAR_POPDEF([gl_next_header])])
+ ])
++
++# Autoconf 2.68 added warnings for our use of AC_COMPILE_IFELSE;
++# this fallback is safe for all earlier autoconf versions.
++m4_define_default([AC_LANG_DEFINES_PROVIDED])
+--- origsrc/srcm4/wchar.m4	2009-06-21 07:31:09.000000000 -0400
++++ src/srcm4/wchar.m4	2011-01-27 22:36:18.057000000 -0500
+@@ -14,8 +14,8 @@ AC_DEFUN([gl_WCHAR_H],
+   AC_REQUIRE([gl_WCHAR_H_DEFAULTS])
+   AC_CACHE_CHECK([whether <wchar.h> is standalone],
+     [gl_cv_header_wchar_h_standalone],
+-    [AC_COMPILE_IFELSE([[#include <wchar.h>
+-wchar_t w;]],
++    [AC_COMPILE_IFELSE([AC_LANG_SOURCE([[#include <wchar.h>
++wchar_t w;]])],
+       [gl_cv_header_wchar_h_standalone=yes],
+       [gl_cv_header_wchar_h_standalone=no])])
+ 
diff --git a/pkgs/development/libraries/libiconv/libiconv-1.13.1-2.wchar.patch b/pkgs/development/libraries/libiconv/libiconv-1.13.1-2.wchar.patch
new file mode 100644
index 000000000000..44d05eb5a03c
--- /dev/null
+++ b/pkgs/development/libraries/libiconv/libiconv-1.13.1-2.wchar.patch
@@ -0,0 +1,125 @@
+--- libiconv-1.13.1.orig/lib/iconv.c	2009-06-21 13:17:33.000000000 +0200
++++ libiconv-1.13.1/lib/iconv.c	2011-01-27 12:46:21.544296281 +0100
+@@ -550,7 +550,7 @@ const char * iconv_canonicalize (const c
+     if (ap->encoding_index == ei_local_wchar_t) {
+       /* On systems which define __STDC_ISO_10646__, wchar_t is Unicode.
+          This is also the case on native Woe32 systems.  */
+-#if __STDC_ISO_10646__ || ((defined _WIN32 || defined __WIN32__) && !defined __CYGWIN__)
++#if __STDC_ISO_10646__ || defined _WIN32 || defined __WIN32__
+       if (sizeof(wchar_t) == 4) {
+         index = ei_ucs4internal;
+         break;
+--- libiconv-1.13.1.orig/lib/iconv_open1.h	2009-06-21 13:17:33.000000000 +0200
++++ libiconv-1.13.1/lib/iconv_open1.h	2011-01-27 12:47:03.119371056 +0100
+@@ -98,7 +98,7 @@
+     if (ap->encoding_index == ei_local_wchar_t) {
+       /* On systems which define __STDC_ISO_10646__, wchar_t is Unicode.
+          This is also the case on native Woe32 systems.  */
+-#if __STDC_ISO_10646__ || ((defined _WIN32 || defined __WIN32__) && !defined __CYGWIN__)
++#if __STDC_ISO_10646__ || defined _WIN32 || defined __WIN32__
+       if (sizeof(wchar_t) == 4) {
+         to_index = ei_ucs4internal;
+         break;
+@@ -174,7 +174,7 @@
+     if (ap->encoding_index == ei_local_wchar_t) {
+       /* On systems which define __STDC_ISO_10646__, wchar_t is Unicode.
+          This is also the case on native Woe32 systems.  */
+-#if __STDC_ISO_10646__ || ((defined _WIN32 || defined __WIN32__) && !defined __CYGWIN__)
++#if __STDC_ISO_10646__ || defined _WIN32 || defined __WIN32__
+       if (sizeof(wchar_t) == 4) {
+         from_index = ei_ucs4internal;
+         break;
+--- libiconv-1.13.1.orig/libcharset/lib/localcharset.c	2009-06-21 13:17:33.000000000 +0200
++++ libiconv-1.13.1/libcharset/lib/localcharset.c	2011-01-27 11:53:33.201852883 +0100
+@@ -52,10 +52,6 @@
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
+@@ -117,7 +113,7 @@ get_charset_aliases (void)
+   cp = charset_aliases;
+   if (cp == NULL)
+     {
+-#if !(defined DARWIN7 || defined VMS || defined WIN32_NATIVE || defined __CYGWIN__)
++#if !(defined DARWIN7 || defined VMS || defined WIN32_NATIVE)
+       FILE *fp;
+       const char *dir;
+       const char *base = "charset.alias";
+@@ -276,7 +272,7 @@ get_charset_aliases (void)
+ 	   "DECKOREAN" "\0" "EUC-KR" "\0";
+ # endif
+ 
+-# if defined WIN32_NATIVE || defined __CYGWIN__
++# if defined WIN32_NATIVE
+       /* To avoid the troubles of installing a separate file in the same
+ 	 directory as the DLL and of retrieving the DLL's directory at
+ 	 runtime, simply inline the aliases here.  */
+@@ -332,55 +328,14 @@ locale_charset (void)
+ 
+ # if HAVE_LANGINFO_CODESET
+ 
+-  /* Most systems support nl_langinfo (CODESET) nowadays.  */
+-  codeset = nl_langinfo (CODESET);
+-
+-#  ifdef __CYGWIN__
+-  /* Cygwin 2006 does not have locales.  nl_langinfo (CODESET) always
+-     returns "US-ASCII".  As long as this is not fixed, return the suffix
+-     of the locale name from the environment variables (if present) or
+-     the codepage as a number.  */
+-  if (codeset != NULL && strcmp (codeset, "US-ASCII") == 0)
+-    {
+-      const char *locale;
+-      static char buf[2 + 10 + 1];
++  /* Most systems support nl_langinfo (CODESET) nowadays.
++  
++     POSIX allows that the returned pointer may point to a static area that
++     may be overwritten by subsequent calls to setlocale or nl_langinfo. */
++  static char codeset_buf[64];
+ 
+-      locale = getenv ("LC_ALL");
+-      if (locale == NULL || locale[0] == '\0')
+-	{
+-	  locale = getenv ("LC_CTYPE");
+-	  if (locale == NULL || locale[0] == '\0')
+-	    locale = getenv ("LANG");
+-	}
+-      if (locale != NULL && locale[0] != '\0')
+-	{
+-	  /* If the locale name contains an encoding after the dot, return
+-	     it.  */
+-	  const char *dot = strchr (locale, '.');
+-
+-	  if (dot != NULL)
+-	    {
+-	      const char *modifier;
+-
+-	      dot++;
+-	      /* Look for the possible @... trailer and remove it, if any.  */
+-	      modifier = strchr (dot, '@');
+-	      if (modifier == NULL)
+-		return dot;
+-	      if (modifier - dot < sizeof (buf))
+-		{
+-		  memcpy (buf, dot, modifier - dot);
+-		  buf [modifier - dot] = '\0';
+-		  return buf;
+-		}
+-	    }
+-	}
+-
+-      /* Woe32 has a function returning the locale's codepage as a number.  */
+-      sprintf (buf, "CP%u", GetACP ());
+-      codeset = buf;
+-    }
+-#  endif
++  codeset_buf[0] = '\0';
++  codeset = strncat (codeset_buf, nl_langinfo (CODESET), sizeof (codeset_buf));
+ 
+ # else
+ 
