From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimproc: Improve build determinism
Date: Sun, 04 Oct 2015 04:47:29 +0000
Message-ID: <10222.patch.fb611394204b@nixpkgs.nixlore.dev>
In-Reply-To: <10222@nixpkgs.nixlore.dev>
References: <10222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10222/commits/fb611394204bacf5698b5b7d7976b10e684ee168
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The makefile changes the name of the library that it builds based on
the presence or absence of /lib*/ld-linux*.so.2, which means it can
break when building on non-NixOS systems.
---
 pkgs/misc/vim-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 4d25b5b73b20..7f8c95339d0d 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -706,7 +706,7 @@ rec {
         --replace vimproc_mac.so vimproc_unix.so \
         --replace vimproc_linux64.so vimproc_unix.so \
         --replace vimproc_linux32.so vimproc_unix.so
-      make -f make_unix.mak
+      make TARGET="autoload/vimproc_unix.so" -f make_unix.mak
     '';
   };
 
