From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] emacs: add aspell as an optional dependency
Date: Mon, 18 May 2015 18:22:08 +0000
Message-ID: <7892.patch.d69b8f51a039@nixpkgs.nixlore.dev>
In-Reply-To: <7892@nixpkgs.nixlore.dev>
References: <7892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7892/commits/d69b8f51a0393689f0ec3ba31ce8b425caf2b291
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for flyspell-mode
---
 pkgs/applications/editors/emacs-24/default.nix | 10 ++++++----
 pkgs/top-level/all-packages.nix                |  1 +
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs-24/default.nix b/pkgs/applications/editors/emacs-24/default.nix
index 86a6166293fc..b0d4c34c8db1 100644
--- a/pkgs/applications/editors/emacs-24/default.nix
+++ b/pkgs/applications/editors/emacs-24/default.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, fetchurl, ncurses, x11, libXaw, libXpm, Xaw3d
 , pkgconfig, gtk, libXft, dbus, libpng, libjpeg, libungif
 , libtiff, librsvg, texinfo, gconf, libxml2, imagemagick, gnutls
-, alsaLib, cairo, acl, gpm, ghostscript
+, alsaLib, cairo, acl, gpm, ghostscript, aspell
 , withX ? !stdenv.isDarwin
 , withGTK3 ? false, gtk3 ? null
 , withGTK2 ? true, gtk2
@@ -21,9 +21,11 @@ let
     else "lucid";
   addExecPath = lib.filter
     (p: p != null)
-    (lib.optionals withX [
-      ghostscript
-    ]);
+    ((lib.optionals withX [
+       ghostscript
+     ]) ++ [
+       aspell
+     ]);
   addSiteLisp = lib.optionalString
     (0 < (lib.length addExecPath))
     ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17fefc6520fd..c9d83dd8702d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10635,6 +10635,7 @@ let
     imagemagick = null;
     acl = null;
     gpm = null;
+    aspell = null;
   };
 
   emacs24-nox = lowPrio (appendToName "nox" (emacs24.override {
