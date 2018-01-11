From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stumpwm: Work around dependency load errors during build
Date: Thu, 11 Jan 2018 08:27:45 +0000
Message-ID: <33734.patch.156c5323cc91@nixpkgs.nixlore.dev>
In-Reply-To: <33734@nixpkgs.nixlore.dev>
References: <33734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33734/commits/156c5323cc916c2fd9095d4ce73a040a645048ff
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/stumpwm/default.nix           | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/stumpwm/default.nix b/pkgs/applications/window-managers/stumpwm/default.nix
index 215b8c38ece4..4291e0c2f00f 100644
--- a/pkgs/applications/window-managers/stumpwm/default.nix
+++ b/pkgs/applications/window-managers/stumpwm/default.nix
@@ -1,5 +1,5 @@
 { stdenv, pkgs, fetchgit, autoconf, sbcl, lispPackages, xdpyinfo, texinfo4
-, makeWrapper , rlwrap, gnused, gnugrep, coreutils, xprop
+, makeWrapper , rlwrap, gnused, gnugrep, coreutils, xprop, writeScript
 , extraModulePaths ? []
 , version }:
 
@@ -29,6 +29,15 @@ let
         patches = [];
     };
   }.${version};
+  sbclWrapper = writeScript "sbcl.sh" ''
+    #!/bin/sh
+    ${lispPackages.clwrapper}/bin/cl-wrapper.sh ${sbcl}/bin/sbcl \
+      --eval "(require 'asdf)" \
+      --eval "(asdf:oos 'asdf:load-op 'cl-ppcre)" \
+      --eval "(asdf:oos 'asdf:load-op 'clx)" \
+      --eval "(asdf:oos 'asdf:load-op 'alexandria)" \
+      "$@"
+  '';
 in
 stdenv.mkDerivation rec {
   name = "stumpwm-${versionSpec.name}";
@@ -46,19 +55,19 @@ stdenv.mkDerivation rec {
   buildInputs = [
     texinfo4 makeWrapper autoconf
     sbcl
+    lispPackages.clwrapper
     lispPackages.clx
     lispPackages.cl-ppcre
     lispPackages.alexandria
     xdpyinfo
   ];
 
-
   # Stripping destroys the generated SBCL image
   dontStrip = true;
 
   configurePhase = ''
     ./autogen.sh
-    ./configure --prefix=$out --with-module-dir=$out/share/stumpwm/modules
+    ./configure --prefix=$out --with-module-dir=$out/share/stumpwm/modules --with-sbcl=${sbclWrapper}
   '';
 
   preBuild = ''
