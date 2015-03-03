From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] add many darwin-specific dependencies
Date: Tue, 03 Mar 2015 22:09:05 +0000
Message-ID: <6653.patch.7640cfb37997@nixpkgs.nixlore.dev>
In-Reply-To: <6653@nixpkgs.nixlore.dev>
References: <6653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6653/commits/7640cfb37997461262d2d7a32f18f468a92321b3
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/default.nix                | 7 +++++--
 pkgs/applications/networking/irc/weechat/default.nix     | 3 ++-
 .../version-management/mercurial/default.nix             | 5 +++--
 pkgs/development/interpreters/lua-5/5.2.nix              | 2 +-
 pkgs/development/interpreters/ruby/ruby-1.9.3.nix        | 5 +++--
 pkgs/development/web/nodejs/default.nix                  | 8 +++-----
 pkgs/stdenv/darwin/default.nix                           | 4 ----
 pkgs/tools/archivers/zip/default.nix                     | 4 ++--
 pkgs/tools/networking/wget/default.nix                   | 9 ++-------
 pkgs/top-level/all-packages.nix                          | 4 +---
 10 files changed, 22 insertions(+), 29 deletions(-)

diff --git a/pkgs/applications/editors/vim/default.nix b/pkgs/applications/editors/vim/default.nix
index 8f27f5409975..bf05553b0a03 100644
--- a/pkgs/applications/editors/vim/default.nix
+++ b/pkgs/applications/editors/vim/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchhg, ncurses, gettext, pkgconfig }:
+{ stdenv, fetchhg, ncurses, gettext, pkgconfig, darwin }:
 
 stdenv.mkDerivation rec {
   name = "vim-${version}";
@@ -13,7 +13,10 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  buildInputs = [ ncurses pkgconfig ];
+  buildInputs = [ ncurses pkgconfig ]
+    ++ stdenv.lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+      Cocoa CoreData CoreServices Foundation darwin.libobjc
+    ]);
   nativeBuildInputs = [ gettext ];
 
   configureFlags = [
diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index d5cc3fb7718f..8dd24c19fc12 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, ncurses, openssl, perl, python, aspell, gnutls
-, zlib, curl , pkgconfig, libgcrypt, ruby, lua5, tcl, guile
+, zlib, curl , pkgconfig, libgcrypt, ruby, lua5, tcl, guile, darwin
 , pythonPackages, cacert, cmake, makeWrapper
 , extraBuildInputs ? [] }:
 
@@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
     [ ncurses perl python openssl aspell gnutls zlib curl pkgconfig
       libgcrypt ruby lua5 tcl guile pythonPackages.pycrypto makeWrapper
       cacert cmake ]
+    ++ stdenv.lib.optional stdenv.isDarwin darwin.libobjc
     ++ extraBuildInputs;
 
   NIX_CFLAGS_COMPILE = "-I${python}/include/${python.libPrefix} -DCA_FILE=${cacert}/etc/ca-bundle.crt";
diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
index c97e9c762a5c..2cdae264cb9e 100644
--- a/pkgs/applications/version-management/mercurial/default.nix
+++ b/pkgs/applications/version-management/mercurial/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, python, makeWrapper, docutils, unzip
+{ stdenv, fetchurl, python, makeWrapper, docutils, unzip, darwin
 , guiSupport ? false, tk ? null, curses }:
 
 let
@@ -17,7 +17,8 @@ stdenv.mkDerivation {
   inherit python; # pass it so that the same version can be used in hg2git
   pythonPackages = [ curses ];
 
-  buildInputs = [ python makeWrapper docutils unzip ];
+  buildInputs = [ python makeWrapper docutils unzip ]
+    ++ stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.ApplicationServices;
 
   makeFlags = "PREFIX=$(out)";
 
diff --git a/pkgs/development/interpreters/lua-5/5.2.nix b/pkgs/development/interpreters/lua-5/5.2.nix
index 1812ccbf7d6e..b5c8004b2efe 100644
--- a/pkgs/development/interpreters/lua-5/5.2.nix
+++ b/pkgs/development/interpreters/lua-5/5.2.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     Description: An Extensible Extension Language
     Version: ${version}
     Requires:
-    Libs: -L$out/lib -llua -lm
+    Libs: -L$out/lib -llua.${version} -lm
     Cflags: -I$out/include
     EOF
   '';
diff --git a/pkgs/development/interpreters/ruby/ruby-1.9.3.nix b/pkgs/development/interpreters/ruby/ruby-1.9.3.nix
index 8c5406afa072..31f2a941e98f 100644
--- a/pkgs/development/interpreters/ruby/ruby-1.9.3.nix
+++ b/pkgs/development/interpreters/ruby/ruby-1.9.3.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, fetchFromGitHub, darwin
+{ stdenv, lib, fetchurl, fetchFromGitHub, darwin, libiconv
 , zlib, zlibSupport ? true
 , openssl, opensslSupport ? true
 , gdbm, gdbmSupport ? true
@@ -33,7 +33,8 @@ stdenv.mkDerivation rec {
   # Have `configure' avoid `/usr/bin/nroff' in non-chroot builds.
   NROFF = "${groff}/bin/nroff";
 
-  buildInputs = ops useRailsExpress [ autoreconfHook bison ]
+  buildInputs = [ libiconv ]
+    ++ ops useRailsExpress [ autoreconfHook bison ]
     ++ (ops cursesSupport [ ncurses readline ] )
     ++ (op docSupport groff )
     ++ (op zlibSupport zlib)
diff --git a/pkgs/development/web/nodejs/default.nix b/pkgs/development/web/nodejs/default.nix
index 6d32e6157dbf..2f10b4cae70e 100644
--- a/pkgs/development/web/nodejs/default.nix
+++ b/pkgs/development/web/nodejs/default.nix
@@ -34,9 +34,7 @@ in stdenv.mkDerivation {
 
   configureFlags = concatMap sharedConfigureFlags (builtins.attrNames deps);
 
-  prePatch = ''
-    patchShebangs .
-  '';
+  prePatch = "patchShebangs .";
 
   patches = if stdenv.isDarwin then [ ./no-xcode.patch ] else null;
 
@@ -44,9 +42,9 @@ in stdenv.mkDerivation {
     (cd tools/gyp; patch -Np1 -i ${../../python-modules/gyp/no-darwin-cflags.patch})
   '' else null;
 
-  buildInputs = [ python which libtool ]
+  buildInputs = [ python which ]
     ++ (optional stdenv.isLinux utillinux)
-    ++ optionals stdenv.isDarwin [ pkgconfig openssl ];
+    ++ optionals stdenv.isDarwin [ pkgconfig openssl darwin.libtool ];
   setupHook = ./setup-hook.sh;
 
   enableParallelBuilding = true;
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 9f3933ed6807..0c8cc8cf6233 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -299,10 +299,6 @@ in rec {
     overrides = orig: persistent4 orig // {
       clang = cc;
       inherit cc;
-
-      # TODO: do this more generally (requires some cleverness due to libtool depending on cctools
-      # depending on libtool)
-      inherit (pkgs.darwin) libtool;
     };
   };
 
diff --git a/pkgs/tools/archivers/zip/default.nix b/pkgs/tools/archivers/zip/default.nix
index 92d8a22fa476..03fe0ec3f0de 100644
--- a/pkgs/tools/archivers/zip/default.nix
+++ b/pkgs/tools/archivers/zip/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, enableNLS ? true, libnatspec ? null }:
+{ stdenv, fetchurl, libiconv, enableNLS ? true, libnatspec ? null }:
 
 assert enableNLS -> libnatspec != null;
 
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
 
   patches = if enableNLS then [ ./natspec-gentoo.patch.bz2 ] else [];
 
-  buildInputs = if enableNLS then [ libnatspec ] else [];
+  buildInputs = [ libiconv ] ++ (if enableNLS then [ libnatspec ] else []);
 
   meta = {
     description = "Compressor/archiver for creating and modifying zipfiles";
diff --git a/pkgs/tools/networking/wget/default.nix b/pkgs/tools/networking/wget/default.nix
index 5a597afd9d37..a602c193f7d1 100644
--- a/pkgs/tools/networking/wget/default.nix
+++ b/pkgs/tools/networking/wget/default.nix
@@ -10,13 +10,8 @@ stdenv.mkDerivation rec {
     sha256 = "1rxhr3jmgbwryzl51di4avqxw9m9j1z2aak8q1npns0p184xsqcj";
   };
 
-  preConfigure = stdenv.lib.optionalString doCheck
-    '' for i in "doc/texi2pod.pl" "util/rmold.pl"
-       do
-         sed -i "$i" -e 's|/usr/bin.*perl|${perl}/bin/perl|g'
-       done
-
-       # Work around lack of DNS resolution in chroots.
+  preConfigure = "patchShebangs .;" + stdenv.lib.optionalString doCheck
+    '' # Work around lack of DNS resolution in chroots.
        for i in "tests/"*.pm "tests/"*.px
        do
          sed -i "$i" -e's/localhost/127.0.0.1/g'
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 739fa9548ca8..5c67e6af1eba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6632,9 +6632,7 @@ let
     then darwin.libunwind
     else callPackage ../development/libraries/libunwind { };
 
-  libuvVersions = recurseIntoAttrs (callPackage ../development/libraries/libuv {
-    libtool = if stdenv.isDarwin then libtool_2 else libtool;
-  });
+  libuvVersions = recurseIntoAttrs (callPackage ../development/libraries/libuv { });
 
   libv4l = lowPrio (v4l_utils.override {
     withQt4 = false;
