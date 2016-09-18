From: "Nicolas Dudebout" <nicolas.dudebout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] emacs: remove srcLocal
Date: Sun, 18 Sep 2016 14:34:56 +0000
Message-ID: <18730.patch.87e1e8a9b0aa@nixpkgs.nixlore.dev>
In-Reply-To: <18730@nixpkgs.nixlore.dev>
References: <18730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18730/commits/87e1e8a9b0aa8bf956c1acdfd20c2b499fc3c1b8
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleaning the .elc files is only needed when developing emacs
locally. This does not really belong in the derivation from a tarball.
---
 pkgs/applications/editors/emacs/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
index 21dbaccf027e..f3488d319653 100644
--- a/pkgs/applications/editors/emacs/default.nix
+++ b/pkgs/applications/editors/emacs/default.nix
@@ -7,7 +7,6 @@
 , withGTK3 ? false, gtk3 ? null
 , withXwidgets ? false, webkitgtk24x ? null, wrapGAppsHook ? null, glib_networking ? null
 , srcRepo ? false, autoconf ? null, automake ? null, texinfo ? null
-, srcLocal ? false
 }:
 
 assert (libXft != null) -> libpng != null;      # probably a bug
@@ -63,8 +62,6 @@ stdenv.mkDerivation rec {
 
   preConfigure = lib.optionalString srcRepo ''
     ./autogen.sh
-  '' + lib.optionalString srcLocal ''
-    find . -name '*.elc' -delete
   '' + ''
     substituteInPlace lisp/international/mule-cmds.el \
       --replace /usr/share/locale ${gettext}/share/locale
