From: "Neil Mayhew" <neil_mayhew@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mythes: Remove spurious dependency on ncurses
Date: Tue, 04 Dec 2018 00:50:51 +0000
Message-ID: <51489.patch.cd7f8ec54b7b@nixpkgs.nixlore.dev>
In-Reply-To: <51489@nixpkgs.nixlore.dev>
References: <51489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51489/commits/cd7f8ec54b7b8fd0ec00bf07261b4d85228023b7
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...om-noinst_PROGRAMS-to-check_PROGRAMS.patch | 26 +++++++++++++++++++
 pkgs/development/libraries/mythes/default.nix |  8 +++---
 2 files changed, 31 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/libraries/mythes/Move-example-from-noinst_PROGRAMS-to-check_PROGRAMS.patch

diff --git a/pkgs/development/libraries/mythes/Move-example-from-noinst_PROGRAMS-to-check_PROGRAMS.patch b/pkgs/development/libraries/mythes/Move-example-from-noinst_PROGRAMS-to-check_PROGRAMS.patch
new file mode 100644
index 000000000000..d7f56245e680
--- /dev/null
+++ b/pkgs/development/libraries/mythes/Move-example-from-noinst_PROGRAMS-to-check_PROGRAMS.patch
@@ -0,0 +1,26 @@
+From 1f5af8770809f15f0f4a5d2cc59af1198cde2fdc Mon Sep 17 00:00:00 2001
+From: Neil Mayhew <neil@neil.mayhew.name>
+Date: Mon, 3 Dec 2018 16:41:57 -0700
+Subject: [PATCH] Move example from noinst_PROGRAMS to check_PROGRAMS
+Content-Type: text/plain; charset=utf-8
+
+---
+ Makefile.am | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/Makefile.am b/Makefile.am
+index c623df9..aba53b4 100644
+--- a/Makefile.am
++++ b/Makefile.am
+@@ -1,6 +1,7 @@
++AUTOMAKE_OPTIONS = foreign
+ ACLOCAL_AMFLAGS = -I m4
+ 
+-noinst_PROGRAMS = example
++check_PROGRAMS = example
+ 
+ dist_bin_SCRIPTS = th_gen_idx.pl
+ 
+-- 
+2.19.1
+
diff --git a/pkgs/development/libraries/mythes/default.nix b/pkgs/development/libraries/mythes/default.nix
index 01bf863bbbb1..6fbb30c40cfa 100644
--- a/pkgs/development/libraries/mythes/default.nix
+++ b/pkgs/development/libraries/mythes/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, hunspell, ncurses, pkgconfig, perl }:
+{ stdenv, fetchurl, autoreconfHook, hunspell, pkgconfig, perl }:
 
 stdenv.mkDerivation rec {
   name = "mythes-1.2.4";
@@ -8,8 +8,10 @@ stdenv.mkDerivation rec {
     sha256 = "0prh19wy1c74kmzkkavm9qslk99gz8h8wmjvwzjc6lf8v2az708y";
   };
 
-  buildInputs = [ hunspell ];
-  nativeBuildInputs = [ ncurses pkgconfig perl ];
+  buildInputs = [ autoreconfHook hunspell ];
+  nativeBuildInputs = [ pkgconfig perl ];
+
+  patches = [ ./Move-example-from-noinst_PROGRAMS-to-check_PROGRAMS.patch ];
 
   meta = {
     homepage = http://hunspell.sourceforge.net/;
