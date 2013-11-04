From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qvim: clean up the code
Date: Mon, 04 Nov 2013 19:04:17 +0000
Message-ID: <1170.patch.c8bb648f0f24@nixpkgs.nixlore.dev>
In-Reply-To: <1170@nixpkgs.nixlore.dev>
References: <1170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1170/commits/c8bb648f0f24ef891e9dead07b9bc6ff46929416
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/qvim.nix | 21 +--------------------
 1 file changed, 1 insertion(+), 20 deletions(-)

diff --git a/pkgs/applications/editors/vim/qvim.nix b/pkgs/applications/editors/vim/qvim.nix
index 85c177f31bce..ca8e71fc58f4 100644
--- a/pkgs/applications/editors/vim/qvim.nix
+++ b/pkgs/applications/editors/vim/qvim.nix
@@ -19,17 +19,8 @@ composableDerivation {
       sha256 = "1qa3xl1b9gqw66p71h53l7ibs4y3zfyj553jss70ybxaxchbhi5b";
     };
 
+    # FIXME: adopt Darwin fixes from vim/default.nix
     preConfigure = assert (! stdenv.isDarwin); "";
-    # # if darwin support is enabled, we want to make sure we're not building with
-    # # OS-installed python framework
-    # preConfigure
-    #   = stdenv.lib.optionalString
-    #     (stdenv.isDarwin && (config.vim.darwin or true)) ''
-    #       # TODO: we should find a better way of doing this as, if the configure
-    #       # file changes, we need to change these line numbers
-    #       sed -i "5641,5644d" src/auto/configure
-    #       sed -i "5648d" src/auto/configure
-    #     '';
 
     configureFlags = [ "--with-vim-name=qvim" "--enable-gui=qt" "--with-features=${args.features}" ];
 
@@ -37,16 +28,6 @@ composableDerivation {
       = [ ncurses pkgconfig libX11 libXext libSM libXpm libXt libXaw libXau
           libXmu libICE qt4];
 
-    # prePatch = "cd src";
-    
-    # patches =
-    #   [ ./patches/7.4.001 ./patches/7.4.002 ./patches/7.4.003 ./patches/7.4.004
-    #     ./patches/7.4.005 ./patches/7.4.006 ./patches/7.4.007 ./patches/7.4.008
-    #     ./patches/7.4.009 ./patches/7.4.010 ./patches/7.4.011 ./patches/7.4.012
-    #     ./patches/7.4.013 ./patches/7.4.014 ./patches/7.4.015 ./patches/7.4.016
-    #     ./patches/7.4.017 ./patches/7.4.018 ./patches/7.4.019 ./patches/7.4.020
-    #     ./patches/7.4.021 ./patches/7.4.022 ./patches/7.4.023 ];
-
     # most interpreters aren't tested yet.. (see python for example how to do it)
     flags = {
         ftNix = {
