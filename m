From: "Nicolas Dudebout" <nicolas.dudebout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] emacs: do not use builder file
Date: Sun, 18 Sep 2016 14:34:52 +0000
Message-ID: <18730.patch.0f4eba8b2594@nixpkgs.nixlore.dev>
In-Reply-To: <18730@nixpkgs.nixlore.dev>
References: <18730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18730/commits/0f4eba8b25949bbd8aa1f5794424e3668ccadab2
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not use the builder file since:
* it was only decribing a generic build
* it only contained some of the phases of the generic build, the other
  ones being in default.nix; this split made understanding the
  derivation more difficult
* having the phases of a generic build in the derivation makes them
  easier to override

Do not remove builder.sh as it is used by macport-24.5.nix.

Before copying the content of builder.sh to default.nix, two chunks were
removed as they were redundant for one, and not relevant any longer for
the other one:
* the preInstall phase was redundant; the substitutions described in it
had already happened in the preConfigure phase
* the linux crt{1,i,n}.o patch was not relevant anymore as all mentions
of these files have been removed in emacs 25.
---
 pkgs/applications/editors/emacs/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
index aa25c96ccb3e..95d844c750b9 100644
--- a/pkgs/applications/editors/emacs/default.nix
+++ b/pkgs/applications/editors/emacs/default.nix
@@ -26,8 +26,6 @@ in
 stdenv.mkDerivation rec {
   name = "emacs-25.1";
 
-  builder = ./builder.sh;
-
   src = fetchurl {
     url = "mirror://gnu//emacs/${name}.tar.xz";
     sha256 = "0cwgyiyymnx4xdg99dm2drfxcyhy2jmyf0rkr9fwj9mwwf77kwhr";
@@ -70,6 +68,14 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.isDarwin && withX)
     "-I${cairo.dev}/include/cairo";
 
+  preConfigure = ''
+    ./autogen.sh
+
+    for i in Makefile.in src/Makefile.in lib-src/Makefile.in leim/Makefile.in; do
+        substituteInPlace $i --replace /bin/pwd pwd
+    done
+  '';
+
   preBuild = ''
     find . -name '*.elc' -delete
   '';
