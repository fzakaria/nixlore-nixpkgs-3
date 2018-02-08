From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] singular: run autoreconfHook
Date: Thu, 08 Feb 2018 05:10:40 +0000
Message-ID: <34724.patch.9d57d8e97faa@nixpkgs.nixlore.dev>
In-Reply-To: <34724@nixpkgs.nixlore.dev>
References: <34724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34724/commits/9d57d8e97faa82f93fd376ded8f295f767871815
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current package complains if you use a different version of automake:
aclocal.m4:70: AM_PROG_AR is expanded from...
configure.ac:25: the top level
configure.ac:23: error: version mismatch.  This is Automake 1.15.1,
configure.ac:23: but the definition used by this AM_INIT_AUTOMAKE
configure.ac:23: comes from Automake 1.15.  You should recreate
configure.ac:23: aclocal.m4 with aclocal and run automake again.
WARNING: 'automake-1.15' is probably too old.
         You should only need it if you modified 'Makefile.am' or
         'configure.ac' or m4 files included by 'configure.ac'.
         The 'automake' program is part of the GNU Automake package:
         <http://www.gnu.org/software/automake>
         It also requires GNU Autoconf, GNU m4 and Perl in order to run:
         <http://www.gnu.org/software/autoconf>
         <http://www.gnu.org/software/m4/>
         <http://www.perl.org/>

run autoreconfHook allows for more flexibility.
---
 pkgs/applications/science/math/singular/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/math/singular/default.nix b/pkgs/applications/science/math/singular/default.nix
index 8cd9355a0f63..401e8968fd68 100644
--- a/pkgs/applications/science/math/singular/default.nix
+++ b/pkgs/applications/science/math/singular/default.nix
@@ -1,5 +1,6 @@
 { stdenv, fetchurl, gmp, bison, perl, autoconf, ncurses, readline, coreutils, pkgconfig
 , asLibsingular ? false
+, autoreconfHook
 }:
 
 stdenv.mkDerivation rec {
@@ -11,8 +12,8 @@ stdenv.mkDerivation rec {
     sha256 = "1j4mcpnwzdp3h4qspk6ww0m67rmx4s11cy17pvzbpf70lm0jzzh2";
   };
 
-  buildInputs = [ gmp perl ncurses readline ];
-  nativeBuildInputs = [ autoconf bison pkgconfig ];
+  buildInputs = [ autoreconfHook gmp perl ncurses readline ];
+  nativeBuildInputs = [ bison pkgconfig ];
 
   preConfigure = ''
     find . -type f -exec sed -e 's@/bin/rm@${coreutils}&@g' -i '{}' ';'
@@ -48,6 +49,6 @@ stdenv.mkDerivation rec {
     platforms = subtractLists platforms.i686 platforms.linux;
     license = licenses.gpl3; # Or GPLv2 at your option - but not GPLv4
     homepage = http://www.singular.uni-kl.de/index.php;
-    downloadPage = "http://www.mathematik.uni-kl.de/ftp/pub/Math/Singular/SOURCES/";
+    downloadPage = http://www.mathematik.uni-kl.de/ftp/pub/Math/Singular/SOURCES/;
   };
 }
