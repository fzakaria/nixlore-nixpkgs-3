From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] emacs24: add ghostscript to exec-path in site-lisp
Date: Mon, 18 May 2015 18:22:06 +0000
Message-ID: <7892.patch.4095dd0e2852@nixpkgs.nixlore.dev>
In-Reply-To: <7892@nixpkgs.nixlore.dev>
References: <7892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7892/commits/4095dd0e28521742512dee02e96c09a1b22cffb2
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is nessecary to make doc-view-mode work properly
---
 .../applications/editors/emacs-24/default.nix | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs-24/default.nix b/pkgs/applications/editors/emacs-24/default.nix
index e0439f45a9c4..f01a23002c79 100644
--- a/pkgs/applications/editors/emacs-24/default.nix
+++ b/pkgs/applications/editors/emacs-24/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, ncurses, x11, libXaw, libXpm, Xaw3d
 , pkgconfig, gtk, libXft, dbus, libpng, libjpeg, libungif
 , libtiff, librsvg, texinfo, gconf, libxml2, imagemagick, gnutls
-, alsaLib, cairo, acl, gpm
+, alsaLib, cairo, acl, gpm, ghostscript
 , withX ? !stdenv.isDarwin
 , withGTK3 ? false, gtk3 ? null
 , withGTK2 ? true, gtk2
@@ -19,6 +19,21 @@ let
     if withGTK3 then "gtk3"
     else if withGTK2 then "gtk2"
     else "lucid";
+  addExecPath = stdenv.lib.filter
+    (p: p != null)
+    (stdenv.lib.optionals withX [
+      ghostscript
+    ]);
+  addSiteLisp = stdenv.lib.optionalString
+    (0 < (stdenv.lib.length addExecPath))
+    ''
+      ;; Where to find additional programs on NixOS
+      (setq exec-path (append exec-path '(
+        ${stdenv.lib.strings.concatMapStringsSep
+          "\n"
+          (p: ''"${p}/bin"'')
+          addExecPath})))
+    '';
 in
 
 stdenv.mkDerivation rec {
@@ -54,9 +69,10 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = stdenv.lib.optionalString (stdenv.isDarwin && withX)
     "-I${cairo}/include/cairo";
 
+  inherit addSiteLisp;
   postInstall = ''
     mkdir -p $out/share/emacs/site-lisp/
-    cp ${./site-start.el} $out/share/emacs/site-lisp/site-start.el
+    echo "$addSiteLisp" | cat ${./site-start.el} - > $out/share/emacs/site-lisp/site-start.el
   '';
 
   doCheck = true;
