From: "Eric Seidel" <gridaphobe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] remove otool
Date: Tue, 03 Mar 2015 22:08:53 +0000
Message-ID: <6653.patch.e6df99a9e394@nixpkgs.nixlore.dev>
In-Reply-To: <6653@nixpkgs.nixlore.dev>
References: <6653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6653/commits/e6df99a9e39474860e703fdc65df5e8fecb6aa2a
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

work done by @copumpkin
---
 .../gobject-introspection/default.nix         |  6 +--
 pkgs/os-specific/darwin/otool/default.nix     | 39 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 2 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/os-specific/darwin/otool/default.nix

diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
index 8263ee7071c9..e97beb352b17 100644
--- a/pkgs/development/libraries/gobject-introspection/default.nix
+++ b/pkgs/development/libraries/gobject-introspection/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, glib, flex, bison, pkgconfig, libffi, python
-, libintlOrEmpty, autoconf, automake, otool }:
+, libintlOrEmpty, autoconf, automake }:
 # now that gobjectIntrospection creates large .gir files (eg gtk3 case)
 # it may be worth thinking about using multiple derivation outputs
 # In that case its about 6MB which could be separated
@@ -16,9 +16,7 @@ stdenv.mkDerivation rec {
     sha256 = "162flbzwzz0b8axab2gimc4dglpaw88fh1d177zfg0whczlpbsln";
   };
 
-  buildInputs = [ flex bison pkgconfig python ]
-    ++ libintlOrEmpty
-    ++ stdenv.lib.optional stdenv.isDarwin otool;
+  buildInputs = [ flex bison pkgconfig python ] ++ libintlOrEmpty;
   propagatedBuildInputs = [ libffi glib ];
 
   # Tests depend on cairo, which is undesirable (it pulls in lots of
diff --git a/pkgs/os-specific/darwin/otool/default.nix b/pkgs/os-specific/darwin/otool/default.nix
deleted file mode 100644
index 671e51542d06..000000000000
--- a/pkgs/os-specific/darwin/otool/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ stdenv }:
-
-assert stdenv.isDarwin;
-/*  this tool only exists on darwin
-    NOTE: it might make sense to compile this from source (maybe it even works for non-darwin)
-    I see cctools source is under GPL2+ as well as APSL 2.0
-    http://opensource.apple.com/release/developer-tools-46/
-*/
-
-stdenv.mkDerivation {
-  name = "otool";
-
-  src = "/usr/bin/otool";
-
-  unpackPhase = "true";
-  configurePhase = "true";
-  buildPhase = "true";
-
-  installPhase = ''
-    mkdir -p "$out/bin"
-    ln -s $src "$out/bin"
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Object file displaying tool";
-    homepage    = https://developer.apple.com/library/mac/documentation/Darwin/Reference/ManPages/man1/otool.1.html;
-    license     = with licenses; [ apsl20 gpl2Plus ];
-    maintainers = with maintainers; [ lovek323 ];
-    platforms   = platforms.darwin;
-
-    longDescription = ''
-      The otool command displays specified parts of object files or libraries.
-      If the, -m option is not used, the file arguments may be of the form
-      libx.a(foo.o), to request information about only that object file and not
-      the entire library.
-    '';
-  };
-}
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61b2908e5a3a..f52b125aff6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -571,8 +571,6 @@ let
 
   lastpass-cli = callPackage ../tools/security/lastpass-cli { };
 
-  otool = callPackage ../os-specific/darwin/otool { };
-
   pass = callPackage ../tools/security/pass {
     gnupg = gnupg1compat;
   };
