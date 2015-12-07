From: "Pascal Wittmann" <PascalWittmann@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] libtorrent: fix evaluation
Date: Mon, 07 Dec 2015 15:06:24 +0000
Message-ID: <11525.patch.217d2d2b24e0@nixpkgs.nixlore.dev>
In-Reply-To: <11525@nixpkgs.nixlore.dev>
References: <11525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11525/commits/217d2d2b24e09b393e87c5819fb054a1d9c9b957
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/p2p/libtorrent/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/p2p/libtorrent/default.nix b/pkgs/tools/networking/p2p/libtorrent/default.nix
index 659d372418e6..4f8c493a0f0d 100644
--- a/pkgs/tools/networking/p2p/libtorrent/default.nix
+++ b/pkgs/tools/networking/p2p/libtorrent/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   preConfigure = "./autogen.sh";
 
   meta = with stdenv.lib; {
-    homepage = src.homepage;
+    homepage = http://www.libtorrent.org/;
     description = "A BitTorrent library written in C++ for *nix, with focus on high performance and good code";
 
     platforms = platforms.unix;
