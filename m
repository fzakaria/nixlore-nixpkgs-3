From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Only build with gtk when buildWithX = true.
Date: Wed, 14 Aug 2013 13:03:00 +0000
Message-ID: <830.patch.72249535475a@nixpkgs.nixlore.dev>
In-Reply-To: <830@nixpkgs.nixlore.dev>
References: <830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/830/commits/72249535475ae8391571cc291e7366856b34fe1d
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/applications/editors/emacs-24/default.nix | 7 +++----
 pkgs/top-level/all-packages.nix                | 1 -
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/emacs-24/default.nix b/pkgs/applications/editors/emacs-24/default.nix
index 02cb21c25b64..0d72d539b0c0 100644
--- a/pkgs/applications/editors/emacs-24/default.nix
+++ b/pkgs/applications/editors/emacs-24/default.nix
@@ -23,12 +23,11 @@ stdenv.mkDerivation rec {
     ++ stdenv.lib.optional stdenv.isLinux dbus
     ++ stdenv.lib.optionals buildWithX [
          x11 libXaw Xaw3d libXpm libpng libjpeg libungif
-         libtiff librsvg libXft imagemagick
-       ]
-    ++ stdenv.lib.optional (gtk != null) gtk;
+         libtiff librsvg libXft imagemagick gtk
+       ];
 
   configureFlags =
-    stdenv.lib.optionals (gtk != null) [ "--with-x-toolkit=gtk" "--with-xft" ]
+    stdenv.lib.optionals buildWithX [ "--with-x-toolkit=gtk" "--with-xft" ]
 
     # On NixOS, help Emacs find `crt*.o'.
     ++ stdenv.lib.optional (stdenv ? glibc)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9b6923ac209..ccc3208a8bb5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7349,7 +7349,6 @@ let
 
   emacs24-nox = (appendToName "nox" (emacs24.override {
     buildWithX = false;
-    gtk = null;
   }));
 
   emacsPackages = emacs: self: let callPackage = newScope self; in rec {
