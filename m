From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] Merge #28906: glibc: 2.25 -> 2.25-49 (upstream patches)
Date: Sun, 15 Oct 2017 20:31:59 +0000
Message-ID: <30448.patch.9efe46d94df8@nixpkgs.nixlore.dev>
In-Reply-To: <30448@nixpkgs.nixlore.dev>
References: <30448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30448/commits/9efe46d94df8dcca349c99986e6c62ef6ba92875
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c660ad42f108869a9dbce9092f793480f6b08ad)
---
 .../libraries/glibc/2.25-49.patch.gz          | Bin 0 -> 89721 bytes
 .../CVE-2017-1000366-rtld-LD_AUDIT.patch      | 209 -----
 ...VE-2017-1000366-rtld-LD_LIBRARY_PATH.patch |  33 -
 .../CVE-2017-1000366-rtld-LD_PRELOAD.patch    | 115 ---
 pkgs/development/libraries/glibc/common.nix   |  33 +-
 .../libraries/glibc/fix-i686-memchr.patch     |  23 -
 .../glibc/glibc-crypt-blowfish.patch          | 795 ------------------
 .../glibc/i686-fix-vectorized-strcspn.patch   |  42 -
 8 files changed, 11 insertions(+), 1239 deletions(-)
 create mode 100644 pkgs/development/libraries/glibc/2.25-49.patch.gz
 delete mode 100644 pkgs/development/libraries/glibc/CVE-2017-1000366-rtld-LD_AUDIT.patch
 delete mode 100644 pkgs/development/libraries/glibc/CVE-2017-1000366-rtld-LD_LIBRARY_PATH.patch
 delete mode 100644 pkgs/development/libraries/glibc/CVE-2017-1000366-rtld-LD_PRELOAD.patch
 delete mode 100644 pkgs/development/libraries/glibc/fix-i686-memchr.patch
 delete mode 100644 pkgs/development/libraries/glibc/glibc-crypt-blowfish.patch
 delete mode 100644 pkgs/development/libraries/glibc/i686-fix-vectorized-strcspn.patch

diff --git a/pkgs/development/libraries/glibc/2.25-49.patch.gz b/pkgs/development/libraries/glibc/2.25-49.patch.gz
new file mode 100644
index 0000000000000000000000000000000000000000..6796347e3795f2c45c400cbb3789ff86f36ebf92
GIT binary patch
literal 89721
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
aS!vxS_onk?i>>7k^9}o-a=EW#WdH!$_JCdh

literal 0
HcmV?d00001

diff --git a/pkgs/development/libraries/glibc/CVE-2017-1000366-rtld-LD_AUDIT.patch b/pkgs/development/libraries/glibc/CVE-2017-1000366-rtld-LD_AUDIT.patch
deleted file mode 100644
index 68e2798181fb..000000000000
--- a/pkgs/development/libraries/glibc/CVE-2017-1000366-rtld-LD_AUDIT.patch
+++ /dev/null
@@ -1,209 +0,0 @@
-From ba67ba3275d47e0080f0e5f09d9f5102c000c97e Mon Sep 17 00:00:00 2001
-Message-Id: <ba67ba3275d47e0080f0e5f09d9f5102c000c97e.1495998948.git.fweimer@redhat.com>
-In-Reply-To: <cover.1495998948.git.fweimer@redhat.com>
-References: <cover.1495998948.git.fweimer@redhat.com>
-From: Florian Weimer <fweimer@redhat.com>
-Date: Sun, 28 May 2017 20:44:52 +0200
-Subject: [PATCH 3/3] rtld: Reject overly long LD_AUDIT path elements
-To: libc-alpha@sourceware.org
-
-Also only process the last LD_AUDIT entry.
----
- elf/rtld.c | 110 ++++++++++++++++++++++++++++++++++++++++++++++++++++---------
- 1 file changed, 95 insertions(+), 15 deletions(-)
-
-diff --git a/elf/rtld.c b/elf/rtld.c
-index 30f0cae..89d8573 100644
---- a/elf/rtld.c
-+++ b/elf/rtld.c
-@@ -116,13 +116,95 @@ dso_name_valid_for_suid (const char *p)
-   return *p != '\0';
- }
- 
--/* List of auditing DSOs.  */
-+/* LD_AUDIT variable contents.  Must be processed before the
-+   audit_list below.  */
-+const char *audit_list_string;
-+
-+/* Cyclic list of auditing DSOs.  audit_list->next is the first
-+   element.  */
- static struct audit_list
- {
-   const char *name;
-   struct audit_list *next;
- } *audit_list;
- 
-+/* Iterator for audit_list_string followed by audit_list.  */
-+struct audit_list_iter
-+{
-+  /* Tail of audit_list_string still needing processing, or NULL.  */
-+  const char *audit_list_tail;
-+
-+  /* The list element returned in the previous iteration.  NULL before
-+     the first element.  */
-+  struct audit_list *previous;
-+
-+  /* Scratch buffer for returning a name which is part of
-+     audit_list_string.  */
-+#ifdef PATH_MAX
-+  char fname[PATH_MAX];
-+#else
-+  char fname[4096];
-+#endif
-+};
-+
-+/* Initialize an audit list iterator.  */
-+static void
-+audit_list_iter_init (struct audit_list_iter *iter)
-+{
-+  iter->audit_list_tail = audit_list_string;
-+  iter->previous = NULL;
-+}
-+
-+/* Iterate through both audit_list_string and audit_list.  */
-+static const char *
-+audit_list_iter_next (struct audit_list_iter *iter)
-+{
-+  if (iter->audit_list_tail != NULL)
-+    {
-+      /* First iterate over audit_list_string.  */
-+      while (*iter->audit_list_tail != '\0')
-+	{
-+	  /* Split audit list at colon.  */
-+	  size_t len = strcspn (iter->audit_list_tail, ":");
-+	  if (len > 0 && len < sizeof(iter->fname))
-+	    {
-+	      memcpy (iter->fname, iter->audit_list_tail, len);
-+	      iter->fname[len] = '\0';
-+	    }
-+	  else
-+	    /* Do not return this name to the caller.  */
-+	    iter->fname[0] = '\0';
-+
-+	  /* Skip over the substring and the following delimiter.  */
-+	  iter->audit_list_tail += len;
-+	  if (*iter->audit_list_tail == ':')
-+	    ++iter->audit_list_tail;
-+
-+	  /* If the name is valid, return it.  */
-+	  if (dso_name_valid_for_suid (iter->fname))
-+	    return iter->fname;
-+	  /* Otherwise, wrap around and try the next name.  */
-+	}
-+      /* Fall through to the procesing of audit_list.  */
-+    }
-+
-+  if (iter->previous == NULL)
-+    {
-+      if (audit_list == NULL)
-+	/* No pre-parsed audit list.  */
-+	return NULL;
-+      /* Start of audit list.  The first list element is at
-+	 audit_list->next (cyclic list).  */
-+      iter->previous = audit_list->next;
-+      return iter->previous->name;
-+    }
-+  if (iter->previous == audit_list)
-+    /* Cyclic list wrap-around.  */
-+    return NULL;
-+  iter->previous = iter->previous->next;
-+  return iter->previous->name;
-+}
-+
- #ifndef HAVE_INLINED_SYSCALLS
- /* Set nonzero during loading and initialization of executable and
-    libraries, cleared before the executable's entry point runs.  This
-@@ -1290,11 +1368,13 @@ of this helper program; chances are you did not intend to run this program.\n\
-     GL(dl_rtld_map).l_tls_modid = _dl_next_tls_modid ();
- 
-   /* If we have auditing DSOs to load, do it now.  */
--  if (__glibc_unlikely (audit_list != NULL))
-+  bool need_security_init = true;
-+  if (__glibc_unlikely (audit_list != NULL)
-+      || __glibc_unlikely (audit_list_string != NULL))
-     {
--      /* Iterate over all entries in the list.  The order is important.  */
-       struct audit_ifaces *last_audit = NULL;
--      struct audit_list *al = audit_list->next;
-+      struct audit_list_iter al_iter;
-+      audit_list_iter_init (&al_iter);
- 
-       /* Since we start using the auditing DSOs right away we need to
- 	 initialize the data structures now.  */
-@@ -1305,9 +1385,14 @@ of this helper program; chances are you did not intend to run this program.\n\
- 	 use different values (especially the pointer guard) and will
- 	 fail later on.  */
-       security_init ();
-+      need_security_init = false;
- 
--      do
-+      while (true)
- 	{
-+	  const char *name = audit_list_iter_next (&al_iter);
-+	  if (name == NULL)
-+	    break;
-+
- 	  int tls_idx = GL(dl_tls_max_dtv_idx);
- 
- 	  /* Now it is time to determine the layout of the static TLS
-@@ -1316,7 +1401,7 @@ of this helper program; chances are you did not intend to run this program.\n\
- 	     no DF_STATIC_TLS bit is set.  The reason is that we know
- 	     glibc will use the static model.  */
- 	  struct dlmopen_args dlmargs;
--	  dlmargs.fname = al->name;
-+	  dlmargs.fname = name;
- 	  dlmargs.map = NULL;
- 
- 	  const char *objname;
-@@ -1329,7 +1414,7 @@ of this helper program; chances are you did not intend to run this program.\n\
- 	    not_loaded:
- 	      _dl_error_printf ("\
- ERROR: ld.so: object '%s' cannot be loaded as audit interface: %s; ignored.\n",
--				al->name, err_str);
-+				name, err_str);
- 	      if (malloced)
- 		free ((char *) err_str);
- 	    }
-@@ -1433,10 +1518,7 @@ ERROR: ld.so: object '%s' cannot be loaded as audit interface: %s; ignored.\n",
- 		  goto not_loaded;
- 		}
- 	    }
--
--	  al = al->next;
- 	}
--      while (al != audit_list->next);
- 
-       /* If we have any auditing modules, announce that we already
- 	 have two objects loaded.  */
-@@ -1700,7 +1782,7 @@ ERROR: ld.so: object '%s' cannot be loaded as audit interface: %s; ignored.\n",
-   if (tcbp == NULL)
-     tcbp = init_tls ();
- 
--  if (__glibc_likely (audit_list == NULL))
-+  if (__glibc_likely (need_security_init))
-     /* Initialize security features.  But only if we have not done it
-        earlier.  */
-     security_init ();
-@@ -2331,9 +2413,7 @@ process_dl_audit (char *str)
-   char *p;
- 
-   while ((p = (strsep) (&str, ":")) != NULL)
--    if (p[0] != '\0'
--	&& (__builtin_expect (! __libc_enable_secure, 1)
--	    || strchr (p, '/') == NULL))
-+    if (dso_name_valid_for_suid (p))
-       {
- 	/* This is using the local malloc, not the system malloc.  The
- 	   memory can never be freed.  */
-@@ -2397,7 +2477,7 @@ process_envvars (enum mode *modep)
- 	      break;
- 	    }
- 	  if (memcmp (envline, "AUDIT", 5) == 0)
--	    process_dl_audit (&envline[6]);
-+	    audit_list_string = &envline[6];
- 	  break;
- 
- 	case 7:
--- 
-2.9.4
-
diff --git a/pkgs/development/libraries/glibc/CVE-2017-1000366-rtld-LD_LIBRARY_PATH.patch b/pkgs/development/libraries/glibc/CVE-2017-1000366-rtld-LD_LIBRARY_PATH.patch
deleted file mode 100644
index 88b1925fa126..000000000000
--- a/pkgs/development/libraries/glibc/CVE-2017-1000366-rtld-LD_LIBRARY_PATH.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From 4d009d39ac9ede0369e268554a181b428f177a80 Mon Sep 17 00:00:00 2001
-Message-Id: <4d009d39ac9ede0369e268554a181b428f177a80.1495998948.git.fweimer@redhat.com>
-In-Reply-To: <cover.1495998948.git.fweimer@redhat.com>
-References: <cover.1495998948.git.fweimer@redhat.com>
-From: Florian Weimer <fweimer@redhat.com>
-Date: Sun, 28 May 2017 20:37:40 +0200
-Subject: [PATCH 1/3] rtld: Completely ignore LD_LIBRARY_PATH for AT_SECURE=1
- programs
-To: libc-alpha@sourceware.org
-
-LD_LIBRARY_PATH can only be used to reorder system search paths, which
-is not useful functionality.
----
- elf/rtld.c | 3 ++-
- 1 file changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/elf/rtld.c b/elf/rtld.c
-index 319ef06..824b6cf 100644
---- a/elf/rtld.c
-+++ b/elf/rtld.c
-@@ -2419,7 +2419,8 @@ process_envvars (enum mode *modep)
- 
- 	case 12:
- 	  /* The library search path.  */
--	  if (memcmp (envline, "LIBRARY_PATH", 12) == 0)
-+	  if (!__libc_enable_secure
-+	      && memcmp (envline, "LIBRARY_PATH", 12) == 0)
- 	    {
- 	      library_path = &envline[13];
- 	      break;
--- 
-2.9.4
-
diff --git a/pkgs/development/libraries/glibc/CVE-2017-1000366-rtld-LD_PRELOAD.patch b/pkgs/development/libraries/glibc/CVE-2017-1000366-rtld-LD_PRELOAD.patch
deleted file mode 100644
index 76be2a3308f6..000000000000
--- a/pkgs/development/libraries/glibc/CVE-2017-1000366-rtld-LD_PRELOAD.patch
+++ /dev/null
@@ -1,115 +0,0 @@
-From 65ff0b7a085b85271ec8fde99f542281b495e3bc Mon Sep 17 00:00:00 2001
-Message-Id: <65ff0b7a085b85271ec8fde99f542281b495e3bc.1495998948.git.fweimer@redhat.com>
-In-Reply-To: <cover.1495998948.git.fweimer@redhat.com>
-References: <cover.1495998948.git.fweimer@redhat.com>
-From: Florian Weimer <fweimer@redhat.com>
-Date: Sun, 28 May 2017 20:57:40 +0200
-Subject: [PATCH 2/3] rtld: Reject overly long LD_PRELOAD path elements
-To: libc-alpha@sourceware.org
-
----
- elf/rtld.c | 69 +++++++++++++++++++++++++++++++++++++++++++++++---------------
- 1 file changed, 53 insertions(+), 16 deletions(-)
-
-diff --git a/elf/rtld.c b/elf/rtld.c
-index 824b6cf..30f0cae 100644
---- a/elf/rtld.c
-+++ b/elf/rtld.c
-@@ -99,6 +99,22 @@ uintptr_t __pointer_chk_guard_local
- strong_alias (__pointer_chk_guard_local, __pointer_chk_guard)
- #endif
- 
-+/* Check that AT_SECURE=0, or that the passed name does not contain
-+   directories and is not overly long.  Reject empty names
-+   unconditionally.  */
-+static bool
-+dso_name_valid_for_suid (const char *p)
-+{
-+  if (__glibc_unlikely (__libc_enable_secure))
-+    {
-+      /* Ignore pathnames with directories for AT_SECURE=1
-+	 programs, and also skip overlong names.  */
-+      size_t len = strlen (p);
-+      if (len >= NAME_MAX || memchr (p, '/', len) != NULL)
-+	return false;
-+    }
-+  return *p != '\0';
-+}
- 
- /* List of auditing DSOs.  */
- static struct audit_list
-@@ -716,6 +732,46 @@ static const char *preloadlist attribute_relro;
- /* Nonzero if information about versions has to be printed.  */
- static int version_info attribute_relro;
- 
-+/* The LD_PRELOAD environment variable gives list of libraries
-+   separated by white space or colons that are loaded before the
-+   executable's dependencies and prepended to the global scope list.
-+   (If the binary is running setuid all elements containing a '/' are
-+   ignored since it is insecure.)  Return the number of preloads
-+   performed.  */
-+unsigned int
-+handle_ld_preload (const char *preloadlist, struct link_map *main_map)
-+{
-+  unsigned int npreloads = 0;
-+  const char *p = preloadlist;
-+#ifdef PATH_MAX
-+  char fname[PATH_MAX];
-+#else
-+  char fname[4096];
-+#endif
-+
-+  while (*p != '\0')
-+    {
-+      /* Split preload list at space/colon.  */
-+      size_t len = strcspn (p, " :");
-+      if (len > 0 && len < sizeof(fname))
-+	{
-+	  memcpy (fname, p, len);
-+	  fname[len] = '\0';
-+	}
-+      else
-+	fname[0] = '\0';
-+
-+      /* Skip over the substring and the following delimiter.  */
-+      p += len;
-+      if (*p == ' ' || *p == ':')
-+	++p;
-+
-+      if (dso_name_valid_for_suid (fname))
-+	npreloads += do_preload (fname, main_map, "LD_PRELOAD");
-+    }
-+  return npreloads;
-+}
-+
- static void
- dl_main (const ElfW(Phdr) *phdr,
- 	 ElfW(Word) phnum,
-@@ -1462,23 +1514,8 @@ ERROR: ld.so: object '%s' cannot be loaded as audit interface: %s; ignored.\n",
- 
-   if (__glibc_unlikely (preloadlist != NULL))
-     {
--      /* The LD_PRELOAD environment variable gives list of libraries
--	 separated by white space or colons that are loaded before the
--	 executable's dependencies and prepended to the global scope
--	 list.  If the binary is running setuid all elements
--	 containing a '/' are ignored since it is insecure.  */
--      char *list = strdupa (preloadlist);
--      char *p;
--
-       HP_TIMING_NOW (start);
--
--      /* Prevent optimizing strsep.  Speed is not important here.  */
--      while ((p = (strsep) (&list, " :")) != NULL)
--	if (p[0] != '\0'
--	    && (__builtin_expect (! __libc_enable_secure, 1)
--		|| strchr (p, '/') == NULL))
--	  npreloads += do_preload (p, main_map, "LD_PRELOAD");
--
-+      npreloads += handle_ld_preload (preloadlist, main_map);
-       HP_TIMING_NOW (stop);
-       HP_TIMING_DIFF (diff, start, stop);
-       HP_TIMING_ACCUM_NT (load_time, diff);
--- 
-2.9.4
-
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 1b53acf12b17..5cb627ed8957 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -19,6 +19,7 @@
 let
   inherit (buildPackages) linuxHeaders;
   version = "2.25";
+  patchSuffix = "-49";
   sha256 = "067bd9bb3390e79aa45911537d13c3721f1d9d3769931a30c2681bfee66f23a0";
   cross = if buildPlatform != hostPlatform then hostPlatform else null;
 in
@@ -38,7 +39,15 @@ stdenv.mkDerivation ({
   enableParallelBuilding = true;
 
   patches =
-    [ /* Have rpcgen(1) look for cpp(1) in $PATH.  */
+    [
+      /*  No tarballs for stable upstream branch, only https://sourceware.org/git/?p=glibc.git
+          $ git co release/2.25/master; git describe
+          glibc-2.25-49-gbc5ace67fe
+          $ git show --reverse glibc-2.25..release/2.25/master | gzip -n -9 --rsyncable - > 2.25-49.patch.gz
+      */
+      ./2.25-49.patch.gz
+
+      /* Have rpcgen(1) look for cpp(1) in $PATH.  */
       ./rpcgen-path.patch
 
       /* Allow NixOS and Nix to handle the locale-archive. */
@@ -50,24 +59,10 @@ stdenv.mkDerivation ({
       /* Don't use /etc/ld.so.preload, but /etc/ld-nix.so.preload.  */
       ./dont-use-system-ld-so-preload.patch
 
-      /* Add blowfish password hashing support.  This is needed for
-         compatibility with old NixOS installations (since NixOS used
-         to default to blowfish). */
-      ./glibc-crypt-blowfish.patch
-
       /* The command "getconf CS_PATH" returns the default search path
          "/bin:/usr/bin", which is inappropriate on NixOS machines. This
          patch extends the search path by "/run/current-system/sw/bin". */
       ./fix_path_attribute_in_getconf.patch
-
-      /* Stack Clash */
-      ./CVE-2017-1000366-rtld-LD_LIBRARY_PATH.patch
-      ./CVE-2017-1000366-rtld-LD_PRELOAD.patch
-      ./CVE-2017-1000366-rtld-LD_AUDIT.patch
-    ]
-    ++ lib.optionals stdenv.isi686 [
-      ./fix-i686-memchr.patch
-      ./i686-fix-vectorized-strcspn.patch
     ]
     ++ lib.optional stdenv.isx86_64 ./fix-x64-abi.patch;
 
@@ -90,12 +85,6 @@ stdenv.mkDerivation ({
     + ''
       cat ${./glibc-remove-datetime-from-nscd.patch} \
         | sed "s,@out@,$out," | patch -p1
-    ''
-    # CVE-2014-8121, see https://bugzilla.redhat.com/show_bug.cgi?id=1165192
-    + ''
-      substituteInPlace ./nss/nss_files/files-XXX.c \
-        --replace 'status = internal_setent (stayopen);' \
-                  'status = internal_setent (1);'
     '';
 
   configureFlags =
@@ -145,7 +134,7 @@ stdenv.mkDerivation ({
 // (removeAttrs args [ "withLinuxHeaders" "withGd" ]) //
 
 {
-  name = name + "-${version}" +
+  name = name + "-${version}${patchSuffix}" +
     lib.optionalString (cross != null) "-${cross.config}";
 
   src = fetchurl {
diff --git a/pkgs/development/libraries/glibc/fix-i686-memchr.patch b/pkgs/development/libraries/glibc/fix-i686-memchr.patch
deleted file mode 100644
index 32564de9f3ae..000000000000
--- a/pkgs/development/libraries/glibc/fix-i686-memchr.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-Fix i686 memchr overflow calculation (BZ#21182)
-
-https://sourceware.org/git/?p=glibc.git;a=commit;h=3abeeec5f46ff03
-diff --git a/sysdeps/i386/i686/multiarch/memchr-sse2.S b/sysdeps/i386/i686/multiarch/memchr-sse2.S
-index 910679c..e41f324 100644
---- a/sysdeps/i386/i686/multiarch/memchr-sse2.S
-+++ b/sysdeps/i386/i686/multiarch/memchr-sse2.S
-@@ -117,7 +117,6 @@ L(crosscache):
- 
- # ifndef USE_AS_RAWMEMCHR
- 	jnz	L(match_case2_prolog1)
--	lea	-16(%edx), %edx
-         /* Calculate the last acceptable address and check for possible
-            addition overflow by using satured math:
-            edx = ecx + edx
-@@ -125,6 +124,7 @@ L(crosscache):
- 	add	%ecx, %edx
- 	sbb	%eax, %eax
- 	or	%eax, %edx
-+	sub	$16, %edx
- 	jbe	L(return_null)
- 	lea	16(%edi), %edi
- # else
diff --git a/pkgs/development/libraries/glibc/glibc-crypt-blowfish.patch b/pkgs/development/libraries/glibc/glibc-crypt-blowfish.patch
deleted file mode 100644
index a0a8acdab63d..000000000000
--- a/pkgs/development/libraries/glibc/glibc-crypt-blowfish.patch
+++ /dev/null
@@ -1,795 +0,0 @@
-From http://cvs.pld-linux.org/cgi-bin/viewvc.cgi/cvs/packages/glibc/glibc-crypt-blowfish.patch?revision=1.7&view=markup
-
-diff -ru -N glibc-2.17-orig/crypt/crypt_blowfish.c glibc-2.17/crypt/crypt_blowfish.c
---- glibc-2.17-orig/crypt/crypt_blowfish.c	1970-01-01 01:00:00.000000000 +0100
-+++ glibc-2.17/crypt/crypt_blowfish.c	2013-01-22 23:30:12.340353965 +0100
-@@ -0,0 +1,743 @@
-+/*
-+ * This code comes from John the Ripper password cracker, with reentrant
-+ * and crypt(3) interfaces added, but optimizations specific to password
-+ * cracking removed.
-+ *
-+ * Written by Solar Designer <solar at openwall.com> in 1998-2002 and
-+ * placed in the public domain.
-+ *
-+ * There's absolutely no warranty.
-+ *
-+ * It is my intent that you should be able to use this on your system,
-+ * as a part of a software package, or anywhere else to improve security,
-+ * ensure compatibility, or for any other purpose. I would appreciate
-+ * it if you give credit where it is due and keep your modifications in
-+ * the public domain as well, but I don't require that in order to let
-+ * you place this code and any modifications you make under a license
-+ * of your choice.
-+ *
-+ * This implementation is compatible with OpenBSD bcrypt.c (version 2a)
-+ * by Niels Provos <provos at citi.umich.edu>, and uses some of his
-+ * ideas. The password hashing algorithm was designed by David Mazieres
-+ * <dm at lcs.mit.edu>.
-+ *
-+ * There's a paper on the algorithm that explains its design decisions:
-+ *
-+ *	http://www.usenix.org/events/usenix99/provos.html
-+ *
-+ * Some of the tricks in BF_ROUND might be inspired by Eric Young's
-+ * Blowfish library (I can't be sure if I would think of something if I
-+ * hadn't seen his code).
-+ */
-+
-+#include <string.h>
-+
-+#include <errno.h>
-+#ifndef __set_errno
-+#define __set_errno(val) errno = (val)
-+#endif
-+
-+#undef __CONST
-+#ifdef __GNUC__
-+#define __CONST __const
-+#else
-+#define __CONST
-+#endif
-+
-+#ifdef __i386__
-+#define BF_ASM				0 /* original OW patch has 1 */
-+#define BF_SCALE			1
-+#elif defined(__alpha__) || defined(__hppa__) || defined(__x86_64__)
-+#define BF_ASM				0
-+#define BF_SCALE			1
-+#else
-+#define BF_ASM				0
-+#define BF_SCALE			0
-+#endif
-+
-+typedef unsigned int BF_word;
-+
-+/* Number of Blowfish rounds, this is also hardcoded into a few places */
-+#define BF_N				16
-+
-+typedef BF_word BF_key[BF_N + 2];
-+
-+typedef struct {
-+	BF_word S[4][0x100];
-+	BF_key P;
-+} BF_ctx;
-+
-+/*
-+ * Magic IV for 64 Blowfish encryptions that we do at the end.
-+ * The string is "OrpheanBeholderScryDoubt" on big-endian.
-+ */
-+static BF_word BF_magic_w[6] = {
-+	0x4F727068, 0x65616E42, 0x65686F6C,
-+	0x64657253, 0x63727944, 0x6F756274
-+};
-+
-+/*
-+ * P-box and S-box tables initialized with digits of Pi.
-+ */
-+static BF_ctx BF_init_state = {
-+	{
-+		{
-+			0xd1310ba6, 0x98dfb5ac, 0x2ffd72db, 0xd01adfb7,
-+			0xb8e1afed, 0x6a267e96, 0xba7c9045, 0xf12c7f99,
-+			0x24a19947, 0xb3916cf7, 0x0801f2e2, 0x858efc16,
-+			0x636920d8, 0x71574e69, 0xa458fea3, 0xf4933d7e,
-+			0x0d95748f, 0x728eb658, 0x718bcd58, 0x82154aee,
-+			0x7b54a41d, 0xc25a59b5, 0x9c30d539, 0x2af26013,
-+			0xc5d1b023, 0x286085f0, 0xca417918, 0xb8db38ef,
-+			0x8e79dcb0, 0x603a180e, 0x6c9e0e8b, 0xb01e8a3e,
-+			0xd71577c1, 0xbd314b27, 0x78af2fda, 0x55605c60,
-+			0xe65525f3, 0xaa55ab94, 0x57489862, 0x63e81440,
-+			0x55ca396a, 0x2aab10b6, 0xb4cc5c34, 0x1141e8ce,
-+			0xa15486af, 0x7c72e993, 0xb3ee1411, 0x636fbc2a,
-+			0x2ba9c55d, 0x741831f6, 0xce5c3e16, 0x9b87931e,
-+			0xafd6ba33, 0x6c24cf5c, 0x7a325381, 0x28958677,
-+			0x3b8f4898, 0x6b4bb9af, 0xc4bfe81b, 0x66282193,
-+			0x61d809cc, 0xfb21a991, 0x487cac60, 0x5dec8032,
-+			0xef845d5d, 0xe98575b1, 0xdc262302, 0xeb651b88,
-+			0x23893e81, 0xd396acc5, 0x0f6d6ff3, 0x83f44239,
-+			0x2e0b4482, 0xa4842004, 0x69c8f04a, 0x9e1f9b5e,
-+			0x21c66842, 0xf6e96c9a, 0x670c9c61, 0xabd388f0,
-+			0x6a51a0d2, 0xd8542f68, 0x960fa728, 0xab5133a3,
-+			0x6eef0b6c, 0x137a3be4, 0xba3bf050, 0x7efb2a98,
-+			0xa1f1651d, 0x39af0176, 0x66ca593e, 0x82430e88,
-+			0x8cee8619, 0x456f9fb4, 0x7d84a5c3, 0x3b8b5ebe,
-+			0xe06f75d8, 0x85c12073, 0x401a449f, 0x56c16aa6,
-+			0x4ed3aa62, 0x363f7706, 0x1bfedf72, 0x429b023d,
-+			0x37d0d724, 0xd00a1248, 0xdb0fead3, 0x49f1c09b,
-+			0x075372c9, 0x80991b7b, 0x25d479d8, 0xf6e8def7,
-+			0xe3fe501a, 0xb6794c3b, 0x976ce0bd, 0x04c006ba,
-+			0xc1a94fb6, 0x409f60c4, 0x5e5c9ec2, 0x196a2463,
-+			0x68fb6faf, 0x3e6c53b5, 0x1339b2eb, 0x3b52ec6f,
-+			0x6dfc511f, 0x9b30952c, 0xcc814544, 0xaf5ebd09,
-+			0xbee3d004, 0xde334afd, 0x660f2807, 0x192e4bb3,
-+			0xc0cba857, 0x45c8740f, 0xd20b5f39, 0xb9d3fbdb,
-+			0x5579c0bd, 0x1a60320a, 0xd6a100c6, 0x402c7279,
-+			0x679f25fe, 0xfb1fa3cc, 0x8ea5e9f8, 0xdb3222f8,
-+			0x3c7516df, 0xfd616b15, 0x2f501ec8, 0xad0552ab,
-+			0x323db5fa, 0xfd238760, 0x53317b48, 0x3e00df82,
-+			0x9e5c57bb, 0xca6f8ca0, 0x1a87562e, 0xdf1769db,
-+			0xd542a8f6, 0x287effc3, 0xac6732c6, 0x8c4f5573,
-+			0x695b27b0, 0xbbca58c8, 0xe1ffa35d, 0xb8f011a0,
-+			0x10fa3d98, 0xfd2183b8, 0x4afcb56c, 0x2dd1d35b,
-+			0x9a53e479, 0xb6f84565, 0xd28e49bc, 0x4bfb9790,
-+			0xe1ddf2da, 0xa4cb7e33, 0x62fb1341, 0xcee4c6e8,
-+			0xef20cada, 0x36774c01, 0xd07e9efe, 0x2bf11fb4,
-+			0x95dbda4d, 0xae909198, 0xeaad8e71, 0x6b93d5a0,
-+			0xd08ed1d0, 0xafc725e0, 0x8e3c5b2f, 0x8e7594b7,
-+			0x8ff6e2fb, 0xf2122b64, 0x8888b812, 0x900df01c,
-+			0x4fad5ea0, 0x688fc31c, 0xd1cff191, 0xb3a8c1ad,
-+			0x2f2f2218, 0xbe0e1777, 0xea752dfe, 0x8b021fa1,
-+			0xe5a0cc0f, 0xb56f74e8, 0x18acf3d6, 0xce89e299,
-+			0xb4a84fe0, 0xfd13e0b7, 0x7cc43b81, 0xd2ada8d9,
-+			0x165fa266, 0x80957705, 0x93cc7314, 0x211a1477,
-+			0xe6ad2065, 0x77b5fa86, 0xc75442f5, 0xfb9d35cf,
-+			0xebcdaf0c, 0x7b3e89a0, 0xd6411bd3, 0xae1e7e49,
-+			0x00250e2d, 0x2071b35e, 0x226800bb, 0x57b8e0af,
-+			0x2464369b, 0xf009b91e, 0x5563911d, 0x59dfa6aa,
-+			0x78c14389, 0xd95a537f, 0x207d5ba2, 0x02e5b9c5,
-+			0x83260376, 0x6295cfa9, 0x11c81968, 0x4e734a41,
-+			0xb3472dca, 0x7b14a94a, 0x1b510052, 0x9a532915,
-+			0xd60f573f, 0xbc9bc6e4, 0x2b60a476, 0x81e67400,
-+			0x08ba6fb5, 0x571be91f, 0xf296ec6b, 0x2a0dd915,
-+			0xb6636521, 0xe7b9f9b6, 0xff34052e, 0xc5855664,
-+			0x53b02d5d, 0xa99f8fa1, 0x08ba4799, 0x6e85076a
-+		}, {
-+			0x4b7a70e9, 0xb5b32944, 0xdb75092e, 0xc4192623,
-+			0xad6ea6b0, 0x49a7df7d, 0x9cee60b8, 0x8fedb266,
-+			0xecaa8c71, 0x699a17ff, 0x5664526c, 0xc2b19ee1,
-+			0x193602a5, 0x75094c29, 0xa0591340, 0xe4183a3e,
-+			0x3f54989a, 0x5b429d65, 0x6b8fe4d6, 0x99f73fd6,
-+			0xa1d29c07, 0xefe830f5, 0x4d2d38e6, 0xf0255dc1,
-+			0x4cdd2086, 0x8470eb26, 0x6382e9c6, 0x021ecc5e,
-+			0x09686b3f, 0x3ebaefc9, 0x3c971814, 0x6b6a70a1,
-+			0x687f3584, 0x52a0e286, 0xb79c5305, 0xaa500737,
-+			0x3e07841c, 0x7fdeae5c, 0x8e7d44ec, 0x5716f2b8,
-+			0xb03ada37, 0xf0500c0d, 0xf01c1f04, 0x0200b3ff,
-+			0xae0cf51a, 0x3cb574b2, 0x25837a58, 0xdc0921bd,
-+			0xd19113f9, 0x7ca92ff6, 0x94324773, 0x22f54701,
-+			0x3ae5e581, 0x37c2dadc, 0xc8b57634, 0x9af3dda7,
-+			0xa9446146, 0x0fd0030e, 0xecc8c73e, 0xa4751e41,
-+			0xe238cd99, 0x3bea0e2f, 0x3280bba1, 0x183eb331,
-+			0x4e548b38, 0x4f6db908, 0x6f420d03, 0xf60a04bf,
-+			0x2cb81290, 0x24977c79, 0x5679b072, 0xbcaf89af,
-+			0xde9a771f, 0xd9930810, 0xb38bae12, 0xdccf3f2e,
-+			0x5512721f, 0x2e6b7124, 0x501adde6, 0x9f84cd87,
-+			0x7a584718, 0x7408da17, 0xbc9f9abc, 0xe94b7d8c,
-+			0xec7aec3a, 0xdb851dfa, 0x63094366, 0xc464c3d2,
-+			0xef1c1847, 0x3215d908, 0xdd433b37, 0x24c2ba16,
-+			0x12a14d43, 0x2a65c451, 0x50940002, 0x133ae4dd,
-+			0x71dff89e, 0x10314e55, 0x81ac77d6, 0x5f11199b,
-+			0x043556f1, 0xd7a3c76b, 0x3c11183b, 0x5924a509,
-+			0xf28fe6ed, 0x97f1fbfa, 0x9ebabf2c, 0x1e153c6e,
-+			0x86e34570, 0xeae96fb1, 0x860e5e0a, 0x5a3e2ab3,
-+			0x771fe71c, 0x4e3d06fa, 0x2965dcb9, 0x99e71d0f,
-+			0x803e89d6, 0x5266c825, 0x2e4cc978, 0x9c10b36a,
-+			0xc6150eba, 0x94e2ea78, 0xa5fc3c53, 0x1e0a2df4,
-+			0xf2f74ea7, 0x361d2b3d, 0x1939260f, 0x19c27960,
-+			0x5223a708, 0xf71312b6, 0xebadfe6e, 0xeac31f66,
-+			0xe3bc4595, 0xa67bc883, 0xb17f37d1, 0x018cff28,
-+			0xc332ddef, 0xbe6c5aa5, 0x65582185, 0x68ab9802,
-+			0xeecea50f, 0xdb2f953b, 0x2aef7dad, 0x5b6e2f84,
-+			0x1521b628, 0x29076170, 0xecdd4775, 0x619f1510,
-+			0x13cca830, 0xeb61bd96, 0x0334fe1e, 0xaa0363cf,
-+			0xb5735c90, 0x4c70a239, 0xd59e9e0b, 0xcbaade14,
-+			0xeecc86bc, 0x60622ca7, 0x9cab5cab, 0xb2f3846e,
-+			0x648b1eaf, 0x19bdf0ca, 0xa02369b9, 0x655abb50,
-+			0x40685a32, 0x3c2ab4b3, 0x319ee9d5, 0xc021b8f7,
-+			0x9b540b19, 0x875fa099, 0x95f7997e, 0x623d7da8,
-+			0xf837889a, 0x97e32d77, 0x11ed935f, 0x16681281,
-+			0x0e358829, 0xc7e61fd6, 0x96dedfa1, 0x7858ba99,
-+			0x57f584a5, 0x1b227263, 0x9b83c3ff, 0x1ac24696,
-+			0xcdb30aeb, 0x532e3054, 0x8fd948e4, 0x6dbc3128,
-+			0x58ebf2ef, 0x34c6ffea, 0xfe28ed61, 0xee7c3c73,
-+			0x5d4a14d9, 0xe864b7e3, 0x42105d14, 0x203e13e0,
-+			0x45eee2b6, 0xa3aaabea, 0xdb6c4f15, 0xfacb4fd0,
-+			0xc742f442, 0xef6abbb5, 0x654f3b1d, 0x41cd2105,
-+			0xd81e799e, 0x86854dc7, 0xe44b476a, 0x3d816250,
-+			0xcf62a1f2, 0x5b8d2646, 0xfc8883a0, 0xc1c7b6a3,
-+			0x7f1524c3, 0x69cb7492, 0x47848a0b, 0x5692b285,
-+			0x095bbf00, 0xad19489d, 0x1462b174, 0x23820e00,
-+			0x58428d2a, 0x0c55f5ea, 0x1dadf43e, 0x233f7061,
-+			0x3372f092, 0x8d937e41, 0xd65fecf1, 0x6c223bdb,
-+			0x7cde3759, 0xcbee7460, 0x4085f2a7, 0xce77326e,
-+			0xa6078084, 0x19f8509e, 0xe8efd855, 0x61d99735,
-+			0xa969a7aa, 0xc50c06c2, 0x5a04abfc, 0x800bcadc,
-+			0x9e447a2e, 0xc3453484, 0xfdd56705, 0x0e1e9ec9,
-+			0xdb73dbd3, 0x105588cd, 0x675fda79, 0xe3674340,
-+			0xc5c43465, 0x713e38d8, 0x3d28f89e, 0xf16dff20,
-+			0x153e21e7, 0x8fb03d4a, 0xe6e39f2b, 0xdb83adf7
-+		}, {
-+			0xe93d5a68, 0x948140f7, 0xf64c261c, 0x94692934,
-+			0x411520f7, 0x7602d4f7, 0xbcf46b2e, 0xd4a20068,
-+			0xd4082471, 0x3320f46a, 0x43b7d4b7, 0x500061af,
-+			0x1e39f62e, 0x97244546, 0x14214f74, 0xbf8b8840,
-+			0x4d95fc1d, 0x96b591af, 0x70f4ddd3, 0x66a02f45,
-+			0xbfbc09ec, 0x03bd9785, 0x7fac6dd0, 0x31cb8504,
-+			0x96eb27b3, 0x55fd3941, 0xda2547e6, 0xabca0a9a,
-+			0x28507825, 0x530429f4, 0x0a2c86da, 0xe9b66dfb,
-+			0x68dc1462, 0xd7486900, 0x680ec0a4, 0x27a18dee,
-+			0x4f3ffea2, 0xe887ad8c, 0xb58ce006, 0x7af4d6b6,
-+			0xaace1e7c, 0xd3375fec, 0xce78a399, 0x406b2a42,
-+			0x20fe9e35, 0xd9f385b9, 0xee39d7ab, 0x3b124e8b,
-+			0x1dc9faf7, 0x4b6d1856, 0x26a36631, 0xeae397b2,
-+			0x3a6efa74, 0xdd5b4332, 0x6841e7f7, 0xca7820fb,
-+			0xfb0af54e, 0xd8feb397, 0x454056ac, 0xba489527,
-+			0x55533a3a, 0x20838d87, 0xfe6ba9b7, 0xd096954b,
-+			0x55a867bc, 0xa1159a58, 0xcca92963, 0x99e1db33,
-+			0xa62a4a56, 0x3f3125f9, 0x5ef47e1c, 0x9029317c,
-+			0xfdf8e802, 0x04272f70, 0x80bb155c, 0x05282ce3,
-+			0x95c11548, 0xe4c66d22, 0x48c1133f, 0xc70f86dc,
-+			0x07f9c9ee, 0x41041f0f, 0x404779a4, 0x5d886e17,
-+			0x325f51eb, 0xd59bc0d1, 0xf2bcc18f, 0x41113564,
-+			0x257b7834, 0x602a9c60, 0xdff8e8a3, 0x1f636c1b,
-+			0x0e12b4c2, 0x02e1329e, 0xaf664fd1, 0xcad18115,
-+			0x6b2395e0, 0x333e92e1, 0x3b240b62, 0xeebeb922,
-+			0x85b2a20e, 0xe6ba0d99, 0xde720c8c, 0x2da2f728,
-+			0xd0127845, 0x95b794fd, 0x647d0862, 0xe7ccf5f0,
-+			0x5449a36f, 0x877d48fa, 0xc39dfd27, 0xf33e8d1e,
-+			0x0a476341, 0x992eff74, 0x3a6f6eab, 0xf4f8fd37,
-+			0xa812dc60, 0xa1ebddf8, 0x991be14c, 0xdb6e6b0d,
-+			0xc67b5510, 0x6d672c37, 0x2765d43b, 0xdcd0e804,
-+			0xf1290dc7, 0xcc00ffa3, 0xb5390f92, 0x690fed0b,
-+			0x667b9ffb, 0xcedb7d9c, 0xa091cf0b, 0xd9155ea3,
-+			0xbb132f88, 0x515bad24, 0x7b9479bf, 0x763bd6eb,
-+			0x37392eb3, 0xcc115979, 0x8026e297, 0xf42e312d,
-+			0x6842ada7, 0xc66a2b3b, 0x12754ccc, 0x782ef11c,
-+			0x6a124237, 0xb79251e7, 0x06a1bbe6, 0x4bfb6350,
-+			0x1a6b1018, 0x11caedfa, 0x3d25bdd8, 0xe2e1c3c9,
-+			0x44421659, 0x0a121386, 0xd90cec6e, 0xd5abea2a,
-+			0x64af674e, 0xda86a85f, 0xbebfe988, 0x64e4c3fe,
-+			0x9dbc8057, 0xf0f7c086, 0x60787bf8, 0x6003604d,
-+			0xd1fd8346, 0xf6381fb0, 0x7745ae04, 0xd736fccc,
-+			0x83426b33, 0xf01eab71, 0xb0804187, 0x3c005e5f,
-+			0x77a057be, 0xbde8ae24, 0x55464299, 0xbf582e61,
-+			0x4e58f48f, 0xf2ddfda2, 0xf474ef38, 0x8789bdc2,
-+			0x5366f9c3, 0xc8b38e74, 0xb475f255, 0x46fcd9b9,
-+			0x7aeb2661, 0x8b1ddf84, 0x846a0e79, 0x915f95e2,
-+			0x466e598e, 0x20b45770, 0x8cd55591, 0xc902de4c,
-+			0xb90bace1, 0xbb8205d0, 0x11a86248, 0x7574a99e,
-+			0xb77f19b6, 0xe0a9dc09, 0x662d09a1, 0xc4324633,
-+			0xe85a1f02, 0x09f0be8c, 0x4a99a025, 0x1d6efe10,
-+			0x1ab93d1d, 0x0ba5a4df, 0xa186f20f, 0x2868f169,
-+			0xdcb7da83, 0x573906fe, 0xa1e2ce9b, 0x4fcd7f52,
-+			0x50115e01, 0xa70683fa, 0xa002b5c4, 0x0de6d027,
-+			0x9af88c27, 0x773f8641, 0xc3604c06, 0x61a806b5,
-+			0xf0177a28, 0xc0f586e0, 0x006058aa, 0x30dc7d62,
-+			0x11e69ed7, 0x2338ea63, 0x53c2dd94, 0xc2c21634,
-+			0xbbcbee56, 0x90bcb6de, 0xebfc7da1, 0xce591d76,
-+			0x6f05e409, 0x4b7c0188, 0x39720a3d, 0x7c927c24,
-+			0x86e3725f, 0x724d9db9, 0x1ac15bb4, 0xd39eb8fc,
-+			0xed545578, 0x08fca5b5, 0xd83d7cd3, 0x4dad0fc4,
-+			0x1e50ef5e, 0xb161e6f8, 0xa28514d9, 0x6c51133c,
-+			0x6fd5c7e7, 0x56e14ec4, 0x362abfce, 0xddc6c837,
-+			0xd79a3234, 0x92638212, 0x670efa8e, 0x406000e0
-+		}, {
-+			0x3a39ce37, 0xd3faf5cf, 0xabc27737, 0x5ac52d1b,
-+			0x5cb0679e, 0x4fa33742, 0xd3822740, 0x99bc9bbe,
-+			0xd5118e9d, 0xbf0f7315, 0xd62d1c7e, 0xc700c47b,
-+			0xb78c1b6b, 0x21a19045, 0xb26eb1be, 0x6a366eb4,
-+			0x5748ab2f, 0xbc946e79, 0xc6a376d2, 0x6549c2c8,
-+			0x530ff8ee, 0x468dde7d, 0xd5730a1d, 0x4cd04dc6,
-+			0x2939bbdb, 0xa9ba4650, 0xac9526e8, 0xbe5ee304,
-+			0xa1fad5f0, 0x6a2d519a, 0x63ef8ce2, 0x9a86ee22,
-+			0xc089c2b8, 0x43242ef6, 0xa51e03aa, 0x9cf2d0a4,
-+			0x83c061ba, 0x9be96a4d, 0x8fe51550, 0xba645bd6,
-+			0x2826a2f9, 0xa73a3ae1, 0x4ba99586, 0xef5562e9,
-+			0xc72fefd3, 0xf752f7da, 0x3f046f69, 0x77fa0a59,
-+			0x80e4a915, 0x87b08601, 0x9b09e6ad, 0x3b3ee593,
-+			0xe990fd5a, 0x9e34d797, 0x2cf0b7d9, 0x022b8b51,
-+			0x96d5ac3a, 0x017da67d, 0xd1cf3ed6, 0x7c7d2d28,
-+			0x1f9f25cf, 0xadf2b89b, 0x5ad6b472, 0x5a88f54c,
-+			0xe029ac71, 0xe019a5e6, 0x47b0acfd, 0xed93fa9b,
-+			0xe8d3c48d, 0x283b57cc, 0xf8d56629, 0x79132e28,
-+			0x785f0191, 0xed756055, 0xf7960e44, 0xe3d35e8c,
-+			0x15056dd4, 0x88f46dba, 0x03a16125, 0x0564f0bd,
-+			0xc3eb9e15, 0x3c9057a2, 0x97271aec, 0xa93a072a,
-+			0x1b3f6d9b, 0x1e6321f5, 0xf59c66fb, 0x26dcf319,
-+			0x7533d928, 0xb155fdf5, 0x03563482, 0x8aba3cbb,
-+			0x28517711, 0xc20ad9f8, 0xabcc5167, 0xccad925f,
-+			0x4de81751, 0x3830dc8e, 0x379d5862, 0x9320f991,
-+			0xea7a90c2, 0xfb3e7bce, 0x5121ce64, 0x774fbe32,
-+			0xa8b6e37e, 0xc3293d46, 0x48de5369, 0x6413e680,
-+			0xa2ae0810, 0xdd6db224, 0x69852dfd, 0x09072166,
-+			0xb39a460a, 0x6445c0dd, 0x586cdecf, 0x1c20c8ae,
-+			0x5bbef7dd, 0x1b588d40, 0xccd2017f, 0x6bb4e3bb,
-+			0xdda26a7e, 0x3a59ff45, 0x3e350a44, 0xbcb4cdd5,
-+			0x72eacea8, 0xfa6484bb, 0x8d6612ae, 0xbf3c6f47,
-+			0xd29be463, 0x542f5d9e, 0xaec2771b, 0xf64e6370,
-+			0x740e0d8d, 0xe75b1357, 0xf8721671, 0xaf537d5d,
-+			0x4040cb08, 0x4eb4e2cc, 0x34d2466a, 0x0115af84,
-+			0xe1b00428, 0x95983a1d, 0x06b89fb4, 0xce6ea048,
-+			0x6f3f3b82, 0x3520ab82, 0x011a1d4b, 0x277227f8,
-+			0x611560b1, 0xe7933fdc, 0xbb3a792b, 0x344525bd,
-+			0xa08839e1, 0x51ce794b, 0x2f32c9b7, 0xa01fbac9,
-+			0xe01cc87e, 0xbcc7d1f6, 0xcf0111c3, 0xa1e8aac7,
-+			0x1a908749, 0xd44fbd9a, 0xd0dadecb, 0xd50ada38,
-+			0x0339c32a, 0xc6913667, 0x8df9317c, 0xe0b12b4f,
-+			0xf79e59b7, 0x43f5bb3a, 0xf2d519ff, 0x27d9459c,
-+			0xbf97222c, 0x15e6fc2a, 0x0f91fc71, 0x9b941525,
-+			0xfae59361, 0xceb69ceb, 0xc2a86459, 0x12baa8d1,
-+			0xb6c1075e, 0xe3056a0c, 0x10d25065, 0xcb03a442,
-+			0xe0ec6e0e, 0x1698db3b, 0x4c98a0be, 0x3278e964,
-+			0x9f1f9532, 0xe0d392df, 0xd3a0342b, 0x8971f21e,
-+			0x1b0a7441, 0x4ba3348c, 0xc5be7120, 0xc37632d8,
-+			0xdf359f8d, 0x9b992f2e, 0xe60b6f47, 0x0fe3f11d,
-+			0xe54cda54, 0x1edad891, 0xce6279cf, 0xcd3e7e6f,
-+			0x1618b166, 0xfd2c1d05, 0x848fd2c5, 0xf6fb2299,
-+			0xf523f357, 0xa6327623, 0x93a83531, 0x56cccd02,
-+			0xacf08162, 0x5a75ebb5, 0x6e163697, 0x88d273cc,
-+			0xde966292, 0x81b949d0, 0x4c50901b, 0x71c65614,
-+			0xe6c6c7bd, 0x327a140a, 0x45e1d006, 0xc3f27b9a,
-+			0xc9aa53fd, 0x62a80f00, 0xbb25bfe2, 0x35bdd2f6,
-+			0x71126905, 0xb2040222, 0xb6cbcf7c, 0xcd769c2b,
-+			0x53113ec0, 0x1640e3d3, 0x38abbd60, 0x2547adf0,
-+			0xba38209c, 0xf746ce76, 0x77afa1c5, 0x20756060,
-+			0x85cbfe4e, 0x8ae88dd8, 0x7aaaf9b0, 0x4cf9aa7e,
-+			0x1948c25c, 0x02fb8a8c, 0x01c36ae4, 0xd6ebe1f9,
-+			0x90d4f869, 0xa65cdea0, 0x3f09252d, 0xc208e69f,
-+			0xb74e6132, 0xce77e25b, 0x578fdfe3, 0x3ac372e6
-+		}
-+	}, {
-+		0x243f6a88, 0x85a308d3, 0x13198a2e, 0x03707344,
-+		0xa4093822, 0x299f31d0, 0x082efa98, 0xec4e6c89,
-+		0x452821e6, 0x38d01377, 0xbe5466cf, 0x34e90c6c,
-+		0xc0ac29b7, 0xc97c50dd, 0x3f84d5b5, 0xb5470917,
-+		0x9216d5d9, 0x8979fb1b
-+	}
-+};
-+
-+static unsigned char BF_itoa64[64 + 1] =
-+	"./ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
-+
-+static unsigned char BF_atoi64[0x60] = {
-+	64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 64, 0, 1,
-+	54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 64, 64, 64, 64, 64,
-+	64, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16,
-+	17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 64, 64, 64, 64, 64,
-+	64, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42,
-+	43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 64, 64, 64, 64, 64
-+};
-+
-+/*
-+ * This may be optimized out if built with function inlining and no BF_ASM.
-+ */
-+static void clean(void *data, int size)
-+{
-+#if BF_ASM
-+	extern void _BF_clean(void *data);
-+#endif
-+	memset(data, 0, size);
-+#if BF_ASM
-+	_BF_clean(data);
-+#endif
-+}
-+
-+#define BF_safe_atoi64(dst, src) \
-+{ \
-+	tmp = (unsigned char)(src); \
-+	if ((unsigned int)(tmp -= 0x20) >= 0x60) return -1; \
-+	tmp = BF_atoi64[tmp]; \
-+	if (tmp > 63) return -1; \
-+	(dst) = tmp; \
-+}
-+
-+static int BF_decode(BF_word *dst, __CONST char *src, int size)
-+{
-+	unsigned char *dptr = (unsigned char *)dst;
-+	unsigned char *end = dptr + size;
-+	unsigned char *sptr = (unsigned char *)src;
-+	unsigned int tmp, c1, c2, c3, c4;
-+
-+	do {
-+		BF_safe_atoi64(c1, *sptr++);
-+		BF_safe_atoi64(c2, *sptr++);
-+		*dptr++ = (c1 << 2) | ((c2 & 0x30) >> 4);
-+		if (dptr >= end) break;
-+
-+		BF_safe_atoi64(c3, *sptr++);
-+		*dptr++ = ((c2 & 0x0F) << 4) | ((c3 & 0x3C) >> 2);
-+		if (dptr >= end) break;
-+
-+		BF_safe_atoi64(c4, *sptr++);
-+		*dptr++ = ((c3 & 0x03) << 6) | c4;
-+	} while (dptr < end);
-+
-+	return 0;
-+}
-+
-+static void BF_encode(char *dst, __CONST BF_word *src, int size)
-+{
-+	unsigned char *sptr = (unsigned char *)src;
-+	unsigned char *end = sptr + size;
-+	unsigned char *dptr = (unsigned char *)dst;
-+	unsigned int c1, c2;
-+
-+	do {
-+		c1 = *sptr++;
-+		*dptr++ = BF_itoa64[c1 >> 2];
-+		c1 = (c1 & 0x03) << 4;
-+		if (sptr >= end) {
-+			*dptr++ = BF_itoa64[c1];
-+			break;
-+		}
-+
-+		c2 = *sptr++;
-+		c1 |= c2 >> 4;
-+		*dptr++ = BF_itoa64[c1];
-+		c1 = (c2 & 0x0f) << 2;
-+		if (sptr >= end) {
-+			*dptr++ = BF_itoa64[c1];
-+			break;
-+		}
-+
-+		c2 = *sptr++;
-+		c1 |= c2 >> 6;
-+		*dptr++ = BF_itoa64[c1];
-+		*dptr++ = BF_itoa64[c2 & 0x3f];
-+	} while (sptr < end);
-+}
-+
-+static void BF_swap(BF_word *x, int count)
-+{
-+	static int endianness_check = 1;
-+	char *is_little_endian = (char *)&endianness_check;
-+	BF_word tmp;
-+
-+	if (*is_little_endian)
-+	do {
-+		tmp = *x;
-+		tmp = (tmp << 16) | (tmp >> 16);
-+		*x++ = ((tmp & 0x00FF00FF) << 8) | ((tmp >> 8) & 0x00FF00FF);
-+	} while (--count);
-+}
-+
-+#if BF_SCALE
-+/* Architectures which can shift addresses left by 2 bits with no extra cost */
-+#define BF_ROUND(L, R, N) \
-+	tmp1 = L & 0xFF; \
-+	tmp2 = L >> 8; \
-+	tmp2 &= 0xFF; \
-+	tmp3 = L >> 16; \
-+	tmp3 &= 0xFF; \
-+	tmp4 = L >> 24; \
-+	tmp1 = data.ctx.S[3][tmp1]; \
-+	tmp2 = data.ctx.S[2][tmp2]; \
-+	tmp3 = data.ctx.S[1][tmp3]; \
-+	tmp3 += data.ctx.S[0][tmp4]; \
-+	tmp3 ^= tmp2; \
-+	R ^= data.ctx.P[N + 1]; \
-+	tmp3 += tmp1; \
-+	R ^= tmp3;
-+#else
-+/* Architectures with no complicated addressing modes supported */
-+#define BF_INDEX(S, i) \
-+	(*((BF_word *)(((unsigned char *)S) + (i))))
-+#define BF_ROUND(L, R, N) \
-+	tmp1 = L & 0xFF; \
-+	tmp1 <<= 2; \
-+	tmp2 = L >> 6; \
-+	tmp2 &= 0x3FC; \
-+	tmp3 = L >> 14; \
-+	tmp3 &= 0x3FC; \
-+	tmp4 = L >> 22; \
-+	tmp4 &= 0x3FC; \
-+	tmp1 = BF_INDEX(data.ctx.S[3], tmp1); \
-+	tmp2 = BF_INDEX(data.ctx.S[2], tmp2); \
-+	tmp3 = BF_INDEX(data.ctx.S[1], tmp3); \
-+	tmp3 += BF_INDEX(data.ctx.S[0], tmp4); \
-+	tmp3 ^= tmp2; \
-+	R ^= data.ctx.P[N + 1]; \
-+	tmp3 += tmp1; \
-+	R ^= tmp3;
-+#endif
-+
-+/*
-+ * Encrypt one block, BF_N is hardcoded here.
-+ */
-+#define BF_ENCRYPT \
-+	L ^= data.ctx.P[0]; \
-+	BF_ROUND(L, R, 0); \
-+	BF_ROUND(R, L, 1); \
-+	BF_ROUND(L, R, 2); \
-+	BF_ROUND(R, L, 3); \
-+	BF_ROUND(L, R, 4); \
-+	BF_ROUND(R, L, 5); \
-+	BF_ROUND(L, R, 6); \
-+	BF_ROUND(R, L, 7); \
-+	BF_ROUND(L, R, 8); \
-+	BF_ROUND(R, L, 9); \
-+	BF_ROUND(L, R, 10); \
-+	BF_ROUND(R, L, 11); \
-+	BF_ROUND(L, R, 12); \
-+	BF_ROUND(R, L, 13); \
-+	BF_ROUND(L, R, 14); \
-+	BF_ROUND(R, L, 15); \
-+	tmp4 = R; \
-+	R = L; \
-+	L = tmp4 ^ data.ctx.P[BF_N + 1];
-+
-+#if BF_ASM
-+#define BF_body() \
-+	_BF_body_r(&data.ctx);
-+#else
-+#define BF_body() \
-+	L = R = 0; \
-+	ptr = data.ctx.P; \
-+	do { \
-+		ptr += 2; \
-+		BF_ENCRYPT; \
-+		*(ptr - 2) = L; \
-+		*(ptr - 1) = R; \
-+	} while (ptr < &data.ctx.P[BF_N + 2]); \
-+\
-+	ptr = data.ctx.S[0]; \
-+	do { \
-+		ptr += 2; \
-+		BF_ENCRYPT; \
-+		*(ptr - 2) = L; \
-+		*(ptr - 1) = R; \
-+	} while (ptr < &data.ctx.S[3][0xFF]);
-+#endif
-+
-+static void BF_set_key(__CONST char *key, BF_key expanded, BF_key initial)
-+{
-+	__CONST char *ptr = key;
-+	int i, j;
-+	BF_word tmp;
-+
-+	for (i = 0; i < BF_N + 2; i++) {
-+		tmp = 0;
-+		for (j = 0; j < 4; j++) {
-+			tmp <<= 8;
-+			tmp |= (unsigned char)*ptr;
-+
-+			if (!*ptr) ptr = key; else ptr++;
-+		}
-+
-+		expanded[i] = tmp;
-+		initial[i] = BF_init_state.P[i] ^ tmp;
-+	}
-+}
-+
-+char *_crypt_blowfish_rn(__CONST char *key, __CONST char *setting,
-+	char *output, int size)
-+{
-+#if BF_ASM
-+	extern void _BF_body_r(BF_ctx *ctx);
-+#endif
-+	struct {
-+		BF_ctx ctx;
-+		BF_key expanded_key;
-+		union {
-+			BF_word salt[4];
-+			BF_word output[6];
-+		} binary;
-+	} data;
-+	BF_word L, R;
-+	BF_word tmp1, tmp2, tmp3, tmp4;
-+	BF_word *ptr;
-+	BF_word count;
-+	int i;
-+
-+	if (size < 7 + 22 + 31 + 1) {
-+		__set_errno(ERANGE);
-+		return NULL;
-+	}
-+
-+	if (setting[0] != '$' ||
-+	    setting[1] != '2' ||
-+	    setting[2] != 'a' ||
-+	    setting[3] != '$' ||
-+	    setting[4] < '0' || setting[4] > '3' ||
-+	    setting[5] < '0' || setting[5] > '9' ||
-+	    setting[6] != '$') {
-+		__set_errno(EINVAL);
-+		return NULL;
-+	}
-+
-+	count = (BF_word)1 << ((setting[4] - '0') * 10 + (setting[5] - '0'));
-+	if (count < 16 || BF_decode(data.binary.salt, &setting[7], 16)) {
-+		clean(data.binary.salt, sizeof(data.binary.salt));
-+		__set_errno(EINVAL);
-+		return NULL;
-+	}
-+	BF_swap(data.binary.salt, 4);
-+
-+	BF_set_key(key, data.expanded_key, data.ctx.P);
-+
-+	memcpy(data.ctx.S, BF_init_state.S, sizeof(data.ctx.S));
-+
-+	L = R = 0;
-+	for (i = 0; i < BF_N + 2; i += 2) {
-+		L ^= data.binary.salt[i & 2];
-+		R ^= data.binary.salt[(i & 2) + 1];
-+		BF_ENCRYPT;
-+		data.ctx.P[i] = L;
-+		data.ctx.P[i + 1] = R;
-+	}
-+
-+	ptr = data.ctx.S[0];
-+	do {
-+		ptr += 4;
-+		L ^= data.binary.salt[(BF_N + 2) & 3];
-+		R ^= data.binary.salt[(BF_N + 3) & 3];
-+		BF_ENCRYPT;
-+		*(ptr - 4) = L;
-+		*(ptr - 3) = R;
-+
-+		L ^= data.binary.salt[(BF_N + 4) & 3];
-+		R ^= data.binary.salt[(BF_N + 5) & 3];
-+		BF_ENCRYPT;
-+		*(ptr - 2) = L;
-+		*(ptr - 1) = R;
-+	} while (ptr < &data.ctx.S[3][0xFF]);
-+
-+	do {
-+		data.ctx.P[0] ^= data.expanded_key[0];
-+		data.ctx.P[1] ^= data.expanded_key[1];
-+		data.ctx.P[2] ^= data.expanded_key[2];
-+		data.ctx.P[3] ^= data.expanded_key[3];
-+		data.ctx.P[4] ^= data.expanded_key[4];
-+		data.ctx.P[5] ^= data.expanded_key[5];
-+		data.ctx.P[6] ^= data.expanded_key[6];
-+		data.ctx.P[7] ^= data.expanded_key[7];
-+		data.ctx.P[8] ^= data.expanded_key[8];
-+		data.ctx.P[9] ^= data.expanded_key[9];
-+		data.ctx.P[10] ^= data.expanded_key[10];
-+		data.ctx.P[11] ^= data.expanded_key[11];
-+		data.ctx.P[12] ^= data.expanded_key[12];
-+		data.ctx.P[13] ^= data.expanded_key[13];
-+		data.ctx.P[14] ^= data.expanded_key[14];
-+		data.ctx.P[15] ^= data.expanded_key[15];
-+		data.ctx.P[16] ^= data.expanded_key[16];
-+		data.ctx.P[17] ^= data.expanded_key[17];
-+
-+		BF_body();
-+
-+		tmp1 = data.binary.salt[0];
-+		tmp2 = data.binary.salt[1];
-+		tmp3 = data.binary.salt[2];
-+		tmp4 = data.binary.salt[3];
-+		data.ctx.P[0] ^= tmp1;
-+		data.ctx.P[1] ^= tmp2;
-+		data.ctx.P[2] ^= tmp3;
-+		data.ctx.P[3] ^= tmp4;
-+		data.ctx.P[4] ^= tmp1;
-+		data.ctx.P[5] ^= tmp2;
-+		data.ctx.P[6] ^= tmp3;
-+		data.ctx.P[7] ^= tmp4;
-+		data.ctx.P[8] ^= tmp1;
-+		data.ctx.P[9] ^= tmp2;
-+		data.ctx.P[10] ^= tmp3;
-+		data.ctx.P[11] ^= tmp4;
-+		data.ctx.P[12] ^= tmp1;
-+		data.ctx.P[13] ^= tmp2;
-+		data.ctx.P[14] ^= tmp3;
-+		data.ctx.P[15] ^= tmp4;
-+		data.ctx.P[16] ^= tmp1;
-+		data.ctx.P[17] ^= tmp2;
-+
-+		BF_body();
-+	} while (--count);
-+
-+	for (i = 0; i < 6; i += 2) {
-+		L = BF_magic_w[i];
-+		R = BF_magic_w[i + 1];
-+
-+		count = 64;
-+		do {
-+			BF_ENCRYPT;
-+		} while (--count);
-+
-+		data.binary.output[i] = L;
-+		data.binary.output[i + 1] = R;
-+	}
-+
-+	memcpy(output, setting, 7 + 22 - 1);
-+	output[7 + 22 - 1] = BF_itoa64[(int)
-+		BF_atoi64[(int)setting[7 + 22 - 1] - 0x20] & 0x30];
-+
-+/* This has to be bug-compatible with the original implementation, so
-+ * only encode 23 of the 24 bytes. :-) */
-+	BF_swap(data.binary.output, 6);
-+	BF_encode(&output[7 + 22], data.binary.output, 23);
-+	output[7 + 22 + 31] = '\0';
-+
-+/* Overwrite the most obvious sensitive data we have on the stack. Note
-+ * that this does not guarantee there's no sensitive data left on the
-+ * stack and/or in registers; I'm not aware of portable code that does. */
-+	clean(&data, sizeof(data));
-+
-+	return output;
-+}
-+
-+char *_crypt_gensalt_blowfish_rn(unsigned long count,
-+	__CONST char *input, int size, char *output, int output_size)
-+{
-+	if (size < 16 || output_size < 7 + 22 + 1 ||
-+	    (count && (count < 4 || count > 31))) {
-+		if (output_size > 0) output[0] = '\0';
-+		__set_errno((output_size < 7 + 22 + 1) ? ERANGE : EINVAL);
-+		return NULL;
-+	}
-+
-+	if (!count) count = 5;
-+
-+	output[0] = '$';
-+	output[1] = '2';
-+	output[2] = 'a';
-+	output[3] = '$';
-+	output[4] = '0' + count / 10;
-+	output[5] = '0' + count % 10;
-+	output[6] = '$';
-+
-+	BF_encode(&output[7], (BF_word *)input, 16);
-+	output[7 + 22] = '\0';
-+
-+	return output;
-+}
-diff -ru -N glibc-2.17-orig/crypt/crypt-entry.c glibc-2.17/crypt/crypt-entry.c
---- glibc-2.17-orig/crypt/crypt-entry.c	2012-12-25 04:02:13.000000000 +0100
-+++ glibc-2.17/crypt/crypt-entry.c	2013-01-22 23:30:12.342353955 +0100
-@@ -61,6 +61,8 @@
- extern char *__sha512_crypt_r (const char *key, const char *salt,
- 			       char *buffer, int buflen);
- extern char *__sha512_crypt (const char *key, const char *salt);
-+extern char *_crypt_blowfish_rn (const char *key, const char *setting,
-+				char *output, int size);
- 
- /* Define our magic string to mark salt for MD5 encryption
-    replacement.  This is meant to be the same as for other MD5 based
-@@ -73,6 +75,9 @@
- /* Magic string for SHA512 encryption.  */
- static const char sha512_salt_prefix[] = "$6$";
- 
-+/* Magic string for Blowfish encryption.  */
-+static const char blowfish_salt_prefix[] = "$2a$";
-+
- /* For use by the old, non-reentrant routines (crypt/encrypt/setkey)  */
- extern struct crypt_data _ufc_foobar;
- 
-@@ -113,6 +118,11 @@
-   if (strncmp (sha512_salt_prefix, salt, sizeof (sha512_salt_prefix) - 1) == 0)
-     return __sha512_crypt_r (key, salt, (char *) data,
- 			     sizeof (struct crypt_data));
-+
-+  /* Try to find out whether we have to use Blowfish encryption replacement.  */
-+  if (strncmp (blowfish_salt_prefix, salt, sizeof (blowfish_salt_prefix) - 1) == 0)
-+    return _crypt_blowfish_rn (key, salt, (char *) data,
-+			     sizeof (struct crypt_data));
- #endif
- 
-   /*
-diff -ru -N glibc-2.17-orig/crypt/Makefile glibc-2.17/crypt/Makefile
---- glibc-2.17-orig/crypt/Makefile	2012-12-25 04:02:13.000000000 +0100
-+++ glibc-2.17/crypt/Makefile	2013-01-22 23:30:12.341353960 +0100
-@@ -26,7 +26,7 @@
- extra-libs-others := $(extra-libs)
- 
- libcrypt-routines := crypt-entry md5-crypt sha256-crypt sha512-crypt crypt \
--		     crypt_util
-+		     crypt_util crypt_blowfish
- 
- tests := cert md5c-test sha256c-test sha512c-test badsalttest
- 
diff --git a/pkgs/development/libraries/glibc/i686-fix-vectorized-strcspn.patch b/pkgs/development/libraries/glibc/i686-fix-vectorized-strcspn.patch
deleted file mode 100644
index ba4ec7c60cb6..000000000000
--- a/pkgs/development/libraries/glibc/i686-fix-vectorized-strcspn.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-From adc7e06fb412a2a1ee52f8cb788caf436335b9f3 Mon Sep 17 00:00:00 2001
-From: Florian Weimer <fweimer@redhat.com>
-Date: Wed, 14 Jun 2017 08:11:22 +0200
-Subject: [PATCH] i686: Add missing IS_IN (libc) guards to vectorized strcspn
-
-Since commit d957c4d3fa48d685ff2726c605c988127ef99395 (i386: Compile
-rtld-*.os with -mno-sse -mno-mmx -mfpmath=387), vector intrinsics can
-no longer be used in ld.so, even if the compiled code never makes it
-into the final ld.so link.  This commit adds the missing IS_IN (libc)
-guard to the SSE 4.2 strcspn implementation, so that it can be used from
-ld.so in the future.
-
-(cherry picked from commit 69052a3a95da37169a08f9e59b2cc1808312753c)
----
- ChangeLog                               | 5 +++++
- sysdeps/i386/i686/multiarch/strcspn-c.c | 6 ++++--
- sysdeps/i386/i686/multiarch/varshift.c  | 4 +++-
- 3 files changed, 12 insertions(+), 3 deletions(-)
-
-diff --git a/sysdeps/i386/i686/multiarch/strcspn-c.c b/sysdeps/i386/i686/multiarch/strcspn-c.c
-index 6d61e19..ec230fb 100644
---- a/sysdeps/i386/i686/multiarch/strcspn-c.c
-+++ b/sysdeps/i386/i686/multiarch/strcspn-c.c
-@@ -1,2 +1,4 @@
--#define __strcspn_sse2 __strcspn_ia32
--#include <sysdeps/x86_64/multiarch/strcspn-c.c>
-+#if IS_IN (libc)
-+# define __strcspn_sse2 __strcspn_ia32
-+# include <sysdeps/x86_64/multiarch/strcspn-c.c>
-+#endif
-diff --git a/sysdeps/i386/i686/multiarch/varshift.c b/sysdeps/i386/i686/multiarch/varshift.c
-index 7760b96..6742a35 100644
---- a/sysdeps/i386/i686/multiarch/varshift.c
-+++ b/sysdeps/i386/i686/multiarch/varshift.c
-@@ -1 +1,3 @@
--#include <sysdeps/x86_64/multiarch/varshift.c>
-+#if IS_IN (libc)
-+# include <sysdeps/x86_64/multiarch/varshift.c>
-+#endif
--- 
-2.9.3
-
