From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdb: 8.1.1 -> 8.2, rework debug-info-from-env
Date: Thu, 06 Sep 2018 22:59:19 +0000
Message-ID: <46229.patch.c81817e25031@nixpkgs.nixlore.dev>
In-Reply-To: <46229@nixpkgs.nixlore.dev>
References: <46229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46229/commits/c81817e25031eabacbfc569e3748b545cc01d084
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/gdb/debug-info-from-env.patch  | 60 ++++++++++---------
 pkgs/development/tools/misc/gdb/default.nix   |  4 +-
 2 files changed, 33 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/tools/misc/gdb/debug-info-from-env.patch b/pkgs/development/tools/misc/gdb/debug-info-from-env.patch
index ad6dca6749e4..a771a44f04cb 100644
--- a/pkgs/development/tools/misc/gdb/debug-info-from-env.patch
+++ b/pkgs/development/tools/misc/gdb/debug-info-from-env.patch
@@ -1,11 +1,18 @@
-Look up .build-id files relative to the directories in the
-colon-separated environment variable NIX_DEBUG_INFO_DIRS, in addition
-to the existing debug-file-directory setting.
+From a7257d97f297efb1884f3ef5bdfac851535828c1 Mon Sep 17 00:00:00 2001
+From: Will Dietz <w@wdtz.org>
+Date: Thu, 6 Sep 2018 17:09:30 -0500
+Subject: [PATCH] debug from env
 
-diff -ru --exclude '*gcore' --exclude '*pdtrace' gdb-8.0-orig/gdb/build-id.c gdb-8.0/gdb/build-id.c
---- gdb-8.0-orig/gdb/build-id.c	2017-06-04 17:51:26.000000000 +0200
-+++ gdb-8.0/gdb/build-id.c	2017-07-28 13:18:10.797375927 +0200
-@@ -67,8 +67,8 @@
+---
+ gdb/build-id.c | 30 +++++++++++++++++++++++++++---
+ gdb/symfile.c  |  4 ++--
+ 2 files changed, 29 insertions(+), 5 deletions(-)
+
+diff --git a/gdb/build-id.c b/gdb/build-id.c
+index c8eacbd1e8..804205f6df 100644
+--- a/gdb/build-id.c
++++ b/gdb/build-id.c
+@@ -67,8 +67,8 @@ build_id_verify (bfd *abfd, size_t check_len, const bfd_byte *check)
  
  /* See build-id.h.  */
  
@@ -14,27 +21,18 @@ diff -ru --exclude '*gcore' --exclude '*pdtrace' gdb-8.0-orig/gdb/build-id.c gdb
 +static gdb_bfd_ref_ptr
 +build_id_to_debug_bfd_in (const char *directories, size_t build_id_len, const bfd_byte *build_id)
  {
-   char *link, *debugdir;
-   VEC (char_ptr) *debugdir_vec;
-@@ -78,7 +78,7 @@
-   int alloc_len;
+   gdb_bfd_ref_ptr abfd;
  
-   /* DEBUG_FILE_DIRECTORY/.build-id/ab/cdef */
--  alloc_len = (strlen (debug_file_directory)
-+  alloc_len = (strlen (directories)
- 	       + (sizeof "/.build-id/" - 1) + 1
- 	       + 2 * build_id_len + (sizeof ".debug" - 1) + 1);
-   link = (char *) alloca (alloc_len);
-@@ -86,7 +86,7 @@
-   /* Keep backward compatibility so that DEBUG_FILE_DIRECTORY being "" will
+@@ -76,7 +76,7 @@ build_id_to_debug_bfd (size_t build_id_len, const bfd_byte *build_id)
       cause "/.build-id/..." lookups.  */
  
--  debugdir_vec = dirnames_to_char_ptr_vec (debug_file_directory);
-+  debugdir_vec = dirnames_to_char_ptr_vec (directories);
-   back_to = make_cleanup_free_char_ptr_vec (debugdir_vec);
+   std::vector<gdb::unique_xmalloc_ptr<char>> debugdir_vec
+-    = dirnames_to_char_ptr_vec (debug_file_directory);
++    = dirnames_to_char_ptr_vec (directories /* debug_file_directory */);
  
-   for (ix = 0; VEC_iterate (char_ptr, debugdir_vec, ix, debugdir); ++ix)
-@@ -137,6 +137,30 @@
+   for (const gdb::unique_xmalloc_ptr<char> &debugdir : debugdir_vec)
+     {
+@@ -123,6 +123,30 @@ build_id_to_debug_bfd (size_t build_id_len, const bfd_byte *build_id)
    return abfd;
  }
  
@@ -64,11 +62,12 @@ diff -ru --exclude '*gcore' --exclude '*pdtrace' gdb-8.0-orig/gdb/build-id.c gdb
 +
  /* See build-id.h.  */
  
- char *
-diff -ru --exclude '*gcore' --exclude '*pdtrace' gdb-8.0-orig/gdb/symfile.c gdb-8.0/gdb/symfile.c
---- gdb-8.0-orig/gdb/symfile.c	2017-06-04 17:51:27.000000000 +0200
-+++ gdb-8.0/gdb/symfile.c	2017-07-28 12:54:05.401586174 +0200
-@@ -1415,8 +1415,8 @@
+ std::string
+diff --git a/gdb/symfile.c b/gdb/symfile.c
+index 39d06d86fa..e043f91cc4 100644
+--- a/gdb/symfile.c
++++ b/gdb/symfile.c
+@@ -1360,8 +1360,8 @@ show_debug_file_directory (struct ui_file *file, int from_tty,
  			   struct cmd_list_element *c, const char *value)
  {
    fprintf_filtered (file,
@@ -79,3 +78,6 @@ diff -ru --exclude '*gcore' --exclude '*pdtrace' gdb-8.0-orig/gdb/symfile.c gdb-
  		    value);
  }
  
+-- 
+2.18.0
+
diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
index a60a77bed30b..3cca6095d22a 100644
--- a/pkgs/development/tools/misc/gdb/default.nix
+++ b/pkgs/development/tools/misc/gdb/default.nix
@@ -13,7 +13,7 @@
 
 let
   basename = "gdb-${version}";
-  version = "8.1.1";
+  version = "8.2";
 in
 
 assert pythonSupport -> python != null;
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnu/gdb/${basename}.tar.xz";
-    sha256 = "0g6hv9xk12aa58w77fydaldqr9a6b0a6bnwsq87jfc6lkcbc7p4p";
+    sha256 = "0fbw6j4z7kmvywwgavn7w3knp860i5i9qnjffc5p52bwkji43963";
   };
 
   patches = [ ./debug-info-from-env.patch ]
