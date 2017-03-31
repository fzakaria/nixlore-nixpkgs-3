From: "Jordan Woehr" <jordanwoehr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghcjs (head): Fix infinite recursion ...
Date: Fri, 31 Mar 2017 18:47:55 +0000
Message-ID: <24510.patch.117797367a0f@nixpkgs.nixlore.dev>
In-Reply-To: <24510@nixpkgs.nixlore.dev>
References: <24510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24510/commits/117797367a0f16f62c10eb1f5d83040c58185a1d
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... in hscolour when building packages.
---
 pkgs/development/compilers/ghcjs/head_stage2.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/ghcjs/head_stage2.nix b/pkgs/development/compilers/ghcjs/head_stage2.nix
index d4247f51b3e3..5808891d4303 100644
--- a/pkgs/development/compilers/ghcjs/head_stage2.nix
+++ b/pkgs/development/compilers/ghcjs/head_stage2.nix
@@ -382,6 +382,7 @@
         version = "1.24.0.0";
         src = "${ghcjsBoot}/boot/cabal/Cabal";
         doCheck = false;
+        hyperlinkSource = false;
         libraryHaskellDepends = [
           array base binary bytestring containers deepseq directory filepath
           pretty process time unix
