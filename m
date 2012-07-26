From: "Alexander Foremny" <alexanderforemny@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] removed unofficial autoconf-2.67 from xbmc branch
Date: Thu, 26 Jul 2012 10:37:15 +0000
Message-ID: <72.patch.d4d1f785dbf3@nixpkgs.nixlore.dev>
In-Reply-To: <72@nixpkgs.nixlore.dev>
References: <72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72/commits/d4d1f785dbf309d4284f1205a3ec9cf41d5a2d48
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/autoconf/2.67.nix | 48 -------------------
 pkgs/top-level/all-packages.nix               |  6 ---
 2 files changed, 54 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/autoconf/2.67.nix

diff --git a/pkgs/development/tools/misc/autoconf/2.67.nix b/pkgs/development/tools/misc/autoconf/2.67.nix
deleted file mode 100644
index 71e67b1f21cc..000000000000
--- a/pkgs/development/tools/misc/autoconf/2.67.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ stdenv, fetchurl, m4, perl }:
-
-stdenv.mkDerivation rec {
-  name = "autoconf-2.67";
-
-  src = fetchurl {
-    url = "mirror://gnu/autoconf/${name}.tar.xz";
-    sha256 = "80c6bda1dd6ab04510d42f594c69a06f98dc5e589683b03c11abd89270502ac1";
-  };
-
-  buildInputs = [ m4 perl ];
-
-  # Work around a known issue in Cygwin.  See
-  # http://thread.gmane.org/gmane.comp.sysutils.autoconf.bugs/6822 for
-  # details.
-  # There are many test failures on `i386-pc-solaris2.11'.
-  # doCheck = ((!stdenv.isCygwin) && (!stdenv.isSunOS));
-  # doCheck = false;
-  # TODO: Enable tests again.
-
-  # Don't fixup "#! /bin/sh" in Autoconf, otherwise it will use the
-  # "fixed" path in generated files!
-  dontPatchShebangs = true;
-
-  enableParallelBuilding = true;
-
-  preCheck =
-    # Make the Autotest test suite run in parallel.
-    '' export TESTSUITEFLAGS="-j$NIX_BUILD_CORES"
-    '';
-
-  meta = {
-    homepage = http://www.gnu.org/software/autoconf/;
-    description = "GNU Autoconf, a part of the GNU Build System";
-
-    longDescription = ''
-      GNU Autoconf is an extensible package of M4 macros that produce
-      shell scripts to automatically configure software source code
-      packages.  These scripts can adapt the packages to many kinds of
-      UNIX-like systems without manual user intervention.  Autoconf
-      creates a configuration script for a package from a template
-      file that lists the operating system features that the package
-      can use, in the form of M4 macro calls.
-    '';
-
-    license = "GPLv2+";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d782e04fad2..7498fb7638c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2848,8 +2848,6 @@ let
 
   autoconf213 = callPackage ../development/tools/misc/autoconf/2.13.nix { };
 
-  autoconf267 = callPackage ../development/tools/misc/autoconf/2.67.nix { };
-
   automake = automake112x;
 
   automake110x = callPackage ../development/tools/misc/automake/automake-1.10.x.nix { };
@@ -8754,8 +8752,4 @@ let
 
   bullet = callPackage ../development/libraries/bullet {};
 
-  xbmc = callPackage ../applications/multimedia/xbmc {
-    #autoconf = autoconf267;
-  };
-
 }; in pkgs
