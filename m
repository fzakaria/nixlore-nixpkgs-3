From: "Marco Schlumpp" <marco.schlumpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: Fixed a warning caused by the "nix-locale-archive.patch" patch.
Date: Thu, 14 May 2015 12:29:17 +0000
Message-ID: <7843.patch.cf34edbf38e9@nixpkgs.nixlore.dev>
In-Reply-To: <7843@nixpkgs.nixlore.dev>
References: <7843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7843/commits/cf34edbf38e91fd09eb5804120c3c33d92e6baea
X-GitHub-Login: jschlumpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a function shouldn't accept any parameters, use "(void)" instead of "()".
---
 .../libraries/glibc/nix-locale-archive.patch  | 36 +++++++++----------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/libraries/glibc/nix-locale-archive.patch b/pkgs/development/libraries/glibc/nix-locale-archive.patch
index 88c8adef9226..fc63f9251d60 100644
--- a/pkgs/development/libraries/glibc/nix-locale-archive.patch
+++ b/pkgs/development/libraries/glibc/nix-locale-archive.patch
@@ -1,12 +1,12 @@
-diff -ru glibc-2.16.0-orig/locale/loadarchive.c glibc-2.16.0/locale/loadarchive.c
---- glibc-2.16.0-orig/locale/loadarchive.c	2012-06-30 15:12:34.000000000 -0400
-+++ glibc-2.16.0/locale/loadarchive.c	2012-09-18 11:57:57.277515212 -0400
-@@ -123,6 +123,25 @@
+diff -ru glibc-2.21-orig/locale/loadarchive.c glibc-2.21/locale/loadarchive.c
+--- glibc-2.21-orig/locale/loadarchive.c	2015-05-14 11:44:02.826785677 +0000
++++ glibc-2.21/locale/loadarchive.c	2015-05-14 11:45:11.144816356 +0000
+@@ -124,6 +124,25 @@
  }
  
  
 +static int
-+open_locale_archive ()
++open_locale_archive (void)
 +{
 +  int fd = -1;
 +  char *path = getenv ("LOCALE_ARCHIVE_2_11");
@@ -27,7 +27,7 @@ diff -ru glibc-2.16.0-orig/locale/loadarchive.c glibc-2.16.0/locale/loadarchive.
  /* Find the locale *NAMEP in the locale archive, and return the
     internalized data structure for its CATEGORY data.  If this locale has
     already been loaded from the archive, just returns the existing data
-@@ -202,7 +221,7 @@
+@@ -203,7 +222,7 @@
        archmapped = &headmap;
  
        /* The archive has never been opened.  */
@@ -36,7 +36,7 @@ diff -ru glibc-2.16.0-orig/locale/loadarchive.c glibc-2.16.0/locale/loadarchive.
        if (fd < 0)
  	/* Cannot open the archive, for whatever reason.  */
  	return NULL;
-@@ -393,8 +412,7 @@
+@@ -398,8 +417,7 @@
  	  if (fd == -1)
  	    {
  	      struct stat64 st;
@@ -46,10 +46,10 @@ diff -ru glibc-2.16.0-orig/locale/loadarchive.c glibc-2.16.0/locale/loadarchive.
  	      if (fd == -1)
  		/* Cannot open the archive, for whatever reason.  */
  		return NULL;
-diff -ru glibc-2.16.0-orig/locale/programs/locale.c glibc-2.16.0/locale/programs/locale.c
---- glibc-2.16.0-orig/locale/programs/locale.c	2012-06-30 15:12:34.000000000 -0400
-+++ glibc-2.16.0/locale/programs/locale.c	2012-09-18 11:53:03.719920947 -0400
-@@ -628,6 +628,20 @@
+diff -ru glibc-2.21-orig/locale/programs/locale.c glibc-2.21/locale/programs/locale.c
+--- glibc-2.21-orig/locale/programs/locale.c	2015-05-14 11:44:02.827785678 +0000
++++ glibc-2.21/locale/programs/locale.c	2015-05-14 11:44:53.902806494 +0000
+@@ -629,6 +629,20 @@
  		  ((const struct nameent *) b)->name);
  }
  
@@ -70,7 +70,7 @@ diff -ru glibc-2.16.0-orig/locale/programs/locale.c glibc-2.16.0/locale/programs
  
  static int
  write_archive_locales (void **all_datap, char *linebuf)
-@@ -641,7 +655,7 @@
+@@ -642,7 +656,7 @@
    int fd, ret = 0;
    uint32_t cnt;
  
@@ -79,10 +79,10 @@ diff -ru glibc-2.16.0-orig/locale/programs/locale.c glibc-2.16.0/locale/programs
    if (fd < 0)
      return 0;
  
-diff -ru glibc-2.16.0-orig/locale/programs/locarchive.c glibc-2.16.0/locale/programs/locarchive.c
---- glibc-2.16.0-orig/locale/programs/locarchive.c	2012-06-30 15:12:34.000000000 -0400
-+++ glibc-2.16.0/locale/programs/locarchive.c	2012-09-18 11:53:03.720920942 -0400
-@@ -509,6 +509,20 @@
+diff -ru glibc-2.21-orig/locale/programs/locarchive.c glibc-2.21/locale/programs/locarchive.c
+--- glibc-2.21-orig/locale/programs/locarchive.c	2015-05-14 11:44:02.827785678 +0000
++++ glibc-2.21/locale/programs/locarchive.c	2015-05-14 11:44:53.902806494 +0000
+@@ -553,6 +553,20 @@
    *ah = new_ah;
  }
  
@@ -103,7 +103,7 @@ diff -ru glibc-2.16.0-orig/locale/programs/locarchive.c glibc-2.16.0/locale/prog
  
  void
  open_archive (struct locarhandle *ah, bool readonly)
-@@ -528,7 +542,7 @@
+@@ -578,7 +592,7 @@
    while (1)
      {
        /* Open the archive.  We must have exclusive write access.  */
@@ -111,4 +111,4 @@ diff -ru glibc-2.16.0-orig/locale/programs/locarchive.c glibc-2.16.0/locale/prog
 +      fd = open_nix_locale_archive (archivefname, readonly ? O_RDONLY : O_RDWR);
        if (fd == -1)
  	{
- 	  /* Maybe the file does not yet exist.  */
+ 	  /* Maybe the file does not yet exist? If we are opening
