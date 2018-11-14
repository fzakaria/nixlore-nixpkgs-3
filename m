From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mtools: remove darwin workarounds, hopefully no longer needed
Date: Wed, 14 Nov 2018 14:34:53 +0000
Message-ID: <50351.patch.bb6d44c5fa7d@nixpkgs.nixlore.dev>
In-Reply-To: <50351@nixpkgs.nixlore.dev>
References: <50351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50351/commits/bb6d44c5fa7d43b89a29e26023ef66a61bfa9db2
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog mentions items such as fixing use of clang,
let's see if patches and such are still required.
---
 pkgs/tools/filesystems/mtools/UNUSED-darwin.patch | 11 -----------
 pkgs/tools/filesystems/mtools/default.nix         |  7 -------
 2 files changed, 18 deletions(-)
 delete mode 100644 pkgs/tools/filesystems/mtools/UNUSED-darwin.patch

diff --git a/pkgs/tools/filesystems/mtools/UNUSED-darwin.patch b/pkgs/tools/filesystems/mtools/UNUSED-darwin.patch
deleted file mode 100644
index 46b790afd30a..000000000000
--- a/pkgs/tools/filesystems/mtools/UNUSED-darwin.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- mtools/sysincludes.h.orig	2017-04-01 20:59:46.083196540 +0100
-+++ mtools/sysincludes.h	2017-04-01 20:59:12.855030456 +0100
-@@ -103,7 +103,7 @@
- # define PACKED __attribute__ ((packed))
- # if __GNUC__ == 2 && __GNUC_MINOR__ > 6 || __GNUC__ >= 3
- /* gcc 2.6.3 doesn't have "unused" */		/* mool */
--#  define UNUSED(x) x __attribute__ ((unused));x
-+#  define UNUSED(x) x
- #  define UNUSEDP __attribute__ ((unused))
- # else
- #  define UNUSED(x) x
diff --git a/pkgs/tools/filesystems/mtools/default.nix b/pkgs/tools/filesystems/mtools/default.nix
index 94769723969b..a579f80fba00 100644
--- a/pkgs/tools/filesystems/mtools/default.nix
+++ b/pkgs/tools/filesystems/mtools/default.nix
@@ -8,13 +8,6 @@ stdenv.mkDerivation rec {
     sha256 = "1vcahr9s6zv1hnrx2bgjnzcas2y951q90r1jvvv4q9v5kwfd6qb0";
   };
 
-  # Prevents errors such as "mainloop.c:89:15: error: expected ')'"
-  # Upstream issue https://lists.gnu.org/archive/html/info-mtools/2014-02/msg00000.html
-  patches = stdenv.lib.optional stdenv.isDarwin ./UNUSED-darwin.patch;
-
-  # fails to find X on darwin
-  configureFlags = stdenv.lib.optional stdenv.isDarwin "--without-x";
-
   doCheck = true;
 
   meta = with stdenv.lib; {
