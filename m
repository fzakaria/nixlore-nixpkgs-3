From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: fix on darwin
Date: Tue, 18 Jun 2013 06:07:26 +0000
Message-ID: <644.patch.844e188f8278@nixpkgs.nixlore.dev>
In-Reply-To: <644@nixpkgs.nixlore.dev>
References: <644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/644/commits/844e188f82785105eb1097162b2c36093e64fa4c
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* include Foundation.h header
* add myself to maintainers
* build with gccApple
---
 pkgs/development/libraries/glib/default.nix | 16 ++++++++--------
 pkgs/top-level/all-packages.nix             |  6 +++++-
 2 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index 47d8d9433245..49cc5d5b0b0b 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -41,7 +41,10 @@ stdenv.mkDerivation (rec {
 
   configureFlags = "--with-pcre=system --disable-fam";
 
-  postConfigure = "sed '/SANE_MALLOC_PROTOS/s,^,//,' -i config.h"; # https://bugzilla.gnome.org/show_bug.cgi?id=698716 :-)
+  postConfigure = "sed '/SANE_MALLOC_PROTOS/s,^,//,' -i config.h"
+    + ( if stdenv.isDarwin then ''
+      sed '24 i #include <Foundation/Foundation.h>'
+    '' else "" );
 
   enableParallelBuilding = true;
 
@@ -54,6 +57,10 @@ stdenv.mkDerivation (rec {
 
   meta = {
     description = "GLib, a C library of programming buildings blocks";
+    homepage    = http://www.gtk.org/;
+    license     = "LGPLv2+";
+    maintainers = with stdenv.lib.maintainers; [ raskin urkud lovek323 ];
+    platforms   = stdenv.lib.platforms.unix;
 
     longDescription = ''
       GLib provides the core application building blocks for libraries
@@ -61,13 +68,6 @@ stdenv.mkDerivation (rec {
       system used in GNOME, the main loop implementation, and a large
       set of utility functions for strings and common data structures.
     '';
-
-    homepage = http://www.gtk.org/;
-
-    license = "LGPLv2+";
-
-    maintainers = with stdenv.lib.maintainers; [raskin urkud];
-    platforms = stdenv.lib.platforms.linux;
   };
 }
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6665eb5ea9e3..c594da7e5f86 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4103,7 +4103,11 @@ let
       gtkmm;
   };
 
-  glib = callPackage ../development/libraries/glib { };
+  glib = callPackage ../development/libraries/glib {
+    stdenv = if stdenv.isDarwin
+      then overrideGCC stdenv gccApple
+      else stdenv;
+  };
   glibmm = callPackage ../development/libraries/glibmm { };
 
   glib_networking = callPackage ../development/libraries/glib-networking {};
