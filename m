From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] allow for vim-huge without gui
Date: Mon, 02 Jun 2014 01:07:53 +0000
Message-ID: <2808.patch.6fabbdec77f3@nixpkgs.nixlore.dev>
In-Reply-To: <2808@nixpkgs.nixlore.dev>
References: <2808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2808/commits/6fabbdec77f333628e94a1302eced44187c2b271
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/configurable.nix | 18 ++++++++++--------
 pkgs/top-level/all-packages.nix                |  5 +++++
 2 files changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/vim/configurable.nix b/pkgs/applications/editors/vim/configurable.nix
index 9e2abffc451e..b59b0c898a89 100644
--- a/pkgs/applications/editors/vim/configurable.nix
+++ b/pkgs/applications/editors/vim/configurable.nix
@@ -1,10 +1,13 @@
 # TODO tidy up eg The patchelf code is patching gvim even if you don't build it..
 # but I have gvim with python support now :) - Marc
-args@{source ? "default", ...}: with args;
-
-
-let inherit (args.composableDerivation) composableDerivation edf; in
-composableDerivation {
+args@{source ? "default", withGui ? true, ...}: with args;
+
+let
+  inherit (args.composableDerivation) composableDerivation edf;
+  guiPkgs = [
+    gtk libX11 libXext libSM libXpm libXt libXaw libXau libXmu glib libICE
+  ];
+in composableDerivation {
   # use gccApple to compile on darwin
   mkDerivation = ( if stdenv.isDarwin
                    then stdenvAdapters.overrideGCC stdenv gccApple
@@ -44,11 +47,10 @@ composableDerivation {
       [ ./python_framework.patch ];
 
     configureFlags
-      = [ "--enable-gui=${args.gui}" "--with-features=${args.features}" ];
+      = [ "--with-features=${args.features}" ] ++ lib.optionals withGui [ "--enable-gui=${args.gui}" ];
 
     nativeBuildInputs
-      = [ ncurses pkgconfig gtk libX11 libXext libSM libXpm libXt libXaw libXau
-          libXmu glib libICE ];
+      = [ ncurses pkgconfig ] ++ lib.optionals withGui guiPkgs;
 
     # most interpreters aren't tested yet.. (see python for example how to do it)
     flags = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d25e33bd81fc..31fcdbcb22bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9586,6 +9586,10 @@ let
 
   vimWrapper = wrapVim vim;
 
+  vimHuge = vim_configurable.override { withGui = false; };
+
+  vimHugeWrapper = wrapVim vimHuge;
+
   vimHugeX = vim_configurable;
 
   vimHugeXWrapper = wrapVim vimHugeX;
@@ -9597,6 +9601,7 @@ let
       libICE;
 
     features = "huge"; # one of  tiny, small, normal, big or huge
+    withGui = true;
     lua = pkgs.lua5;
     gui = config.vim.gui or "auto";
 
