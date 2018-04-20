From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] glibc: security patches from upstream
Date: Fri, 20 Apr 2018 11:49:37 +0000
Message-ID: <39230.patch.6566d0a1a261@nixpkgs.nixlore.dev>
In-Reply-To: <39230@nixpkgs.nixlore.dev>
References: <39230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39230/commits/6566d0a1a2615101e3f167fd8cafd06395495683
X-GitHub-Login: joehealy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are very simple, so the probability of backporting error is very low.
---
 pkgs/development/libraries/glibc/common.nix   |  2 ++
 .../libraries/glibc/cve-2009-5064.patch       | 34 +++++++++++++++++++
 .../libraries/glibc/cve-2017-15670.patch      | 15 ++++++++
 3 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/libraries/glibc/cve-2009-5064.patch
 create mode 100644 pkgs/development/libraries/glibc/cve-2017-15670.patch

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 5cb627ed8957..6d2e884bd2da 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation ({
           $ git show --reverse glibc-2.25..release/2.25/master | gzip -n -9 --rsyncable - > 2.25-49.patch.gz
       */
       ./2.25-49.patch.gz
+      ./cve-2017-15670.patch
+      ./cve-2009-5064.patch
 
       /* Have rpcgen(1) look for cpp(1) in $PATH.  */
       ./rpcgen-path.patch
diff --git a/pkgs/development/libraries/glibc/cve-2009-5064.patch b/pkgs/development/libraries/glibc/cve-2009-5064.patch
new file mode 100644
index 000000000000..a8bdb612f6e3
--- /dev/null
+++ b/pkgs/development/libraries/glibc/cve-2009-5064.patch
@@ -0,0 +1,34 @@
+https://sourceware.org/bugzilla/show_bug.cgi?id=21955
+https://sourceware.org/git/gitweb.cgi?p=glibc.git;h=eedca9772e99c72ab4
+diff --git a/elf/ldd.bash.in b/elf/ldd.bash.in
+index 7dd1fccf24..686785e235 100644
+--- a/elf/ldd.bash.in
++++ b/elf/ldd.bash.in
+@@ -164,18 +164,6 @@ warning: you do not have execution permission for" "\`$file'" >&2
+       fi
+     done
+     case $ret in
+-    0)
+-      # If the program exits with exit code 5, it means the process has been
+-      # invoked with __libc_enable_secure.  Fall back to running it through
+-      # the dynamic linker.
+-      try_trace "$file"
+-      rc=$?
+-      if [ $rc = 5 ]; then
+-	try_trace "$RTLD" "$file"
+-	rc=$?
+-      fi
+-      [ $rc = 0 ] || result=1
+-      ;;
+     1)
+       # This can be a non-ELF binary or no binary at all.
+       nonelf "$file" || {
+@@ -183,7 +171,7 @@ warning: you do not have execution permission for" "\`$file'" >&2
+ 	result=1
+       }
+       ;;
+-    2)
++    0|2)
+       try_trace "$RTLD" "$file" || result=1
+       ;;
+     *)
diff --git a/pkgs/development/libraries/glibc/cve-2017-15670.patch b/pkgs/development/libraries/glibc/cve-2017-15670.patch
new file mode 100644
index 000000000000..0cd99fe0cf56
--- /dev/null
+++ b/pkgs/development/libraries/glibc/cve-2017-15670.patch
@@ -0,0 +1,15 @@
+https://sourceware.org/bugzilla/show_bug.cgi?id=22320
+https://sourceware.org/git/gitweb.cgi?p=glibc.git;h=c369d66e5426a30e472
+diff --git a/posix/glob.c b/posix/glob.c
+index 076ab2bd72..15a6c0cf13 100644
+--- a/posix/glob.c
++++ b/posix/glob.c
+@@ -790,7 +790,7 @@ __glob (const char *pattern, int flags, int (*errfunc) (const char *, int),
+ 		  *p = '\0';
+ 		}
+ 	      else
+-		*((char *) mempcpy (newp, dirname + 1, end_name - dirname))
++		*((char *) mempcpy (newp, dirname + 1, end_name - dirname - 1))
+ 		  = '\0';
+ 	      user_name = newp;
+ 	    }
