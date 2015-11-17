From: "Daniel Jour" <Daniel.Oertwig@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use provided tarball release, though untested
Date: Tue, 17 Nov 2015 00:39:16 +0000
Message-ID: <11080.patch.2d79062dae3e@nixpkgs.nixlore.dev>
In-Reply-To: <11080@nixpkgs.nixlore.dev>
References: <11080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11080/commits/2d79062dae3e30abddacfa9e62ac98b988b23e52
X-GitHub-Login: musteresel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/x3270/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/x3270/default.nix b/pkgs/applications/misc/x3270/default.nix
index 7f03551b6b3a..41c20553032b 100644
--- a/pkgs/applications/misc/x3270/default.nix
+++ b/pkgs/applications/misc/x3270/default.nix
@@ -1,12 +1,12 @@
-{ stdenv, fetchgit, autoconf, x11, bdftopcf, mkfontdir, ncurses, tcl,
+{ stdenv, fetchurl, autoconf, x11, bdftopcf, mkfontdir, ncurses, tcl,
   libXaw }:
 
 stdenv.mkDerivation {
   name = "x3270-3.4ga9";
-  src = fetchgit {
-    url = git://git.code.sf.net/p/x3270/code;
-    rev = "refs/tags/3.4ga9";
-    sha256 = "a9e0cf49862d9746e7a273e00a66bbd053cf38c3ed816d6ace19af597576743f";
+
+  src = fetchurl {
+    url = mirror://sourceforge/x3270/suite3270-3.4ga9-src.tgz;
+    sha256 = "07iwv4j4d2n7f6iffv2xfi1lyp4vr0m9qw40pidw15h1jczxgps9";
   };
 
   patches = [ ./repair-interpreter.patch ];
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
 
   buildInputs = [ autoconf x11 bdftopcf mkfontdir ncurses tcl libXaw];
   
-  preConfigure = "make -f Makefile.aux prepare";
+  preConfigure = "make -f Makefile.aux prepare"; # TODO possibly unneeded with tarball
   configureFlags = "--enable-unix"; # TODO only build part of the tools
   preBuild = "make depend";
   installTargets = "install"; # TODO install.man target fails
