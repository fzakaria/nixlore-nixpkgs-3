From: =?utf-8?q?St=C3=A9phane_Jourdois?= <sjourdois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: acct: add apple_sdk.libs.utmp dep
Date: Wed, 11 Nov 2015 15:07:19 +0000
Message-ID: <10969.patch.10a60f5c20c6@nixpkgs.nixlore.dev>
In-Reply-To: <10969@nixpkgs.nixlore.dev>
References: <10969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10969/commits/10a60f5c20c6b0db7138bfc34ea4296bc99b844b
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fix files path (coming from man pages)
---
 pkgs/tools/system/acct/darwin_files.patch | 82 +++++++++++++++++++++++
 pkgs/tools/system/acct/default.nix        |  6 +-
 pkgs/top-level/all-packages.nix           |  4 +-
 3 files changed, 90 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/tools/system/acct/darwin_files.patch

diff --git a/pkgs/tools/system/acct/darwin_files.patch b/pkgs/tools/system/acct/darwin_files.patch
new file mode 100644
index 000000000000..d7a99152046a
--- /dev/null
+++ b/pkgs/tools/system/acct/darwin_files.patch
@@ -0,0 +1,82 @@
+--- a/configure	2014-11-08 05:55:50.000000000 +0100
++++ b/configure	2015-11-11 15:20:43.000000000 +0100
+@@ -29621,75 +29621,19 @@
+ #include <utmp.h>
+ 
+ #ifndef WTMP_FILE
+-#  if defined(__FreeBSD__) || defined (__NetBSD__) || defined(__linux__) \
+-        || defined(__FreeBSD_kernel__) || defined(__GLIBC__)
+-#    define WTMP_FILE "/var/log/account/wtmp"
+-#  else
+-#    if defined(sun) || defined(AMIX)
+-#      define WTMP_FILE "/var/adm/wtmp"
+-#    else
+-#      if defined(sgi) || defined(SVR4)
+-#        define WTMP_FILE "/usr/adm/wtmp"
+-#      else
+-#        define WTMP_FILE "/usr/adm/wtmp"
+-#      endif
+-#    endif
+-#  endif
++#    define WTMP_FILE "/var/log/wtmp"
+ #endif
+ 
+ #ifndef ACCT_FILE
+-#  if defined(__FreeBSD__) || defined(__linux__) \
+-        || defined(__FreeBSD_kernel__) || defined(__GLIBC__)
+-#    define ACCT_FILE "/var/log/account/pacct"
+-#  else
+-#    if defined(__NetBSD__)
+-#      define ACCT_FILE "/var/log/account/acct"
+-#    else
+-#      if defined(sun) || defined(AMIX)
+-#        define ACCT_FILE "/var/adm/pacct"
+-#      else
+-#        if defined(sgi) || defined(SVR4) || defined(M_XENIX)
+-#          define ACCT_FILE "/usr/adm/pacct"
+-#        else
+-#          define ACCT_FILE "/usr/adm/acct"
+-#        endif
+-#      endif
+-#    endif
+-#  endif
++#    define ACCT_FILE "/var/account/acct"
+ #endif
+ 
+ #ifndef SAVACCT_FILE
+-#  if defined(__FreeBSD__) || defined(__NetBSD__) || defined(__linux__) \
+-        || defined(__FreeBSD_kernel__) || defined(__GLIBC__)
+-#    define SAVACCT_FILE "/var/log/account/savacct"
+-#  else
+-#    if defined(sun) || defined(AMIX)
+-#      define SAVACCT_FILE "/var/adm/savacct"
+-#    else
+-#      if defined(sgi) || defined(SVR4)
+-#        define SAVACCT_FILE "/usr/adm/savacct"
+-#      else
+-#        define SAVACCT_FILE "/usr/adm/savacct"
+-#      endif
+-#    endif
+-#  endif
++#    define SAVACCT_FILE "/var/account/savacct"
+ #endif
+ 
+ #ifndef USRACCT_FILE
+-#  if defined(__FreeBSD__) || defined(__NetBSD__) || defined(__linux__) \
+-        || defined(__FreeBSD_kernel__) || defined(__GLIBC__)
+-#    define USRACCT_FILE "/var/log/account/usracct"
+-#  else
+-#    if defined(sun) || defined(AMIX)
+-#      define USRACCT_FILE "/var/adm/usracct"
+-#    else
+-#      if defined(sgi) || defined(SVR4)
+-#        define USRACCT_FILE "/usr/adm/usracct"
+-#      else
+-#        define USRACCT_FILE "/usr/adm/usracct"
+-#      endif
+-#    endif
+-#  endif
++#    define USRACCT_FILE "/var/account/usracct"
+ #endif
+ 
+ main ()
diff --git a/pkgs/tools/system/acct/default.nix b/pkgs/tools/system/acct/default.nix
index c99d20d7953e..be84f96146e7 100644
--- a/pkgs/tools/system/acct/default.nix
+++ b/pkgs/tools/system/acct/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv }:
+{ fetchurl, stdenv, utmp }:
 
 stdenv.mkDerivation rec {
   name = "acct-6.6.2";
@@ -8,6 +8,10 @@ stdenv.mkDerivation rec {
     sha256 = "0081hzkcxw9aslpsakridj15m0wbnkdhm210fzbg021vi4pppm4f";
   };
 
+  buildInputs = stdenv.lib.optional stdenv.isDarwin utmp;
+
+  patches = stdenv.lib.optional stdenv.isDarwin ./darwin_files.patch;
+
   doCheck = true;
 
   meta = with stdenv.lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9b6d6c1a819..a1772ea7fb21 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -477,7 +477,9 @@ let
 
   abduco = callPackage ../tools/misc/abduco { };
 
-  acct = callPackage ../tools/system/acct { };
+  acct = callPackage ../tools/system/acct {
+    inherit (darwin.apple_sdk.libs) utmp;
+  };
 
   acoustidFingerprinter = callPackage ../tools/audio/acoustid-fingerprinter {
     ffmpeg = ffmpeg_1;
