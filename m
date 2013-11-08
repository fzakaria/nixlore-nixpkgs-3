From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qvim: chage platforms from 'unix' to 'linux'
Date: Fri, 08 Nov 2013 08:26:48 +0000
Message-ID: <1189.patch.2b1b4f3d3a3b@nixpkgs.nixlore.dev>
In-Reply-To: <1189@nixpkgs.nixlore.dev>
References: <1189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1189/commits/2b1b4f3d3a3b48b05916da29e44ae78a4b1532c1
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no Darwin machine available so lets test qvim on Linux for now
---
 pkgs/applications/editors/vim/qvim.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/qvim.nix b/pkgs/applications/editors/vim/qvim.nix
index ca8e71fc58f4..15a147319a15 100644
--- a/pkgs/applications/editors/vim/qvim.nix
+++ b/pkgs/applications/editors/vim/qvim.nix
@@ -19,7 +19,8 @@ composableDerivation {
       sha256 = "1qa3xl1b9gqw66p71h53l7ibs4y3zfyj553jss70ybxaxchbhi5b";
     };
 
-    # FIXME: adopt Darwin fixes from vim/default.nix
+    # FIXME: adopt Darwin fixes from vim/default.nix, then chage meta.platforms.linux
+    # to meta.platforms.unix
     preConfigure = assert (! stdenv.isDarwin); "";
 
     configureFlags = [ "--with-vim-name=qvim" "--enable-gui=qt" "--with-features=${args.features}" ];
@@ -108,7 +109,7 @@ composableDerivation {
     description = "The most popular clone of the VI editor (Qt GUI fork)";
     homepage    = https://bitbucket.org/equalsraf/vim-qt/wiki/Home;
     maintainers = with maintainers; [ smironov ];
-    platforms   = platforms.unix;
+    platforms   = platforms.linux;
   };
 })
 
