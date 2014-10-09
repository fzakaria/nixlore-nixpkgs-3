From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/47] glibc: put back the nscd check, by $out instead of date
Date: Thu, 09 Oct 2014 13:58:31 +0000
Message-ID: <4438.patch.e316672dcb9b@nixpkgs.nixlore.dev>
In-Reply-To: <4438@nixpkgs.nixlore.dev>
References: <4438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4438/commits/e316672dcb9b5adf57f2e3317d4db4ae9466a0ba
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why they feel they need to check the compatibility by build date,
so I would keep check against $out, which is a better nix equivalent.

Also, expression refactoring (put comments out of hash-changing bash).
---
 .../libraries/glibc/2.19/common.nix           | 23 +++++++++++--------
 .../glibc-remove-datetime-from-nscd.patch     |  6 ++---
 2 files changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.19/common.nix b/pkgs/development/libraries/glibc/2.19/common.nix
index 09f07d4e67b0..23efc01a3975 100644
--- a/pkgs/development/libraries/glibc/2.19/common.nix
+++ b/pkgs/development/libraries/glibc/2.19/common.nix
@@ -64,22 +64,25 @@ stdenv.mkDerivation ({
 
       /* Remove references to the compilation date.  */
       ./glibc-remove-date-from-compilation-banner.patch
-
-      /* Remove the date and time from nscd.  It is used as a protocol
-         compatibility check, but we assume nix takes care of that for
-         us. */
-      ./glibc-remove-datetime-from-nscd.patch
     ];
 
-  postPatch = ''
+  postPatch =
     # Needed for glibc to build with the gnumake 3.82
     # http://comments.gmane.org/gmane.linux.lfs.support/31227
-    sed -i 's/ot \$/ot:\n\ttouch $@\n$/' manual/Makefile
-
+    ''
+      sed -i 's/ot \$/ot:\n\ttouch $@\n$/' manual/Makefile
+    ''
     # nscd needs libgcc, and we don't want it dynamically linked
     # because we don't want it to depend on bootstrap-tools libs.
-    echo "LDFLAGS-nscd += -static-libgcc" >> nscd/Makefile
-  '';
+    + ''
+      echo "LDFLAGS-nscd += -static-libgcc" >> nscd/Makefile
+    ''
+    # Replace the date and time in nscd by $out.
+    #  It is used as a protocol compatibility check.
+    + ''
+      cat ${./glibc-remove-datetime-from-nscd.patch} \
+        | sed "s,@out@,$out," | patch -p1
+    '';
 
   configureFlags =
     [ "-C"
diff --git a/pkgs/development/libraries/glibc/2.19/glibc-remove-datetime-from-nscd.patch b/pkgs/development/libraries/glibc/2.19/glibc-remove-datetime-from-nscd.patch
index 83b61799c4c7..0a5456ea5c42 100644
--- a/pkgs/development/libraries/glibc/2.19/glibc-remove-datetime-from-nscd.patch
+++ b/pkgs/development/libraries/glibc/2.19/glibc-remove-datetime-from-nscd.patch
@@ -1,11 +1,11 @@
---- a/nscd/nscd_stat.c	2014-04-08 20:35:24.253715420 +0200
-+++ b/nscd/nscd_stat.c	2014-04-08 20:38:32.526634400 +0200
+--- a/nscd/nscd_stat.c
++++ b/nscd/nscd_stat.c
 @@ -37,7 +37,7 @@
  
  
  /* We use this to make sure the receiver is the same.  */
 -static const char compilation[21] = __DATE__ " " __TIME__;
-+static const char compilation[21] = "Thu  1 1970 00:00:01"; /* __DATE__ " " __TIME__; */
++static const char compilation[21] = "@out@";
  
  /* Statistic data for one database.  */
  struct dbstat
