From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/68] ghcjs: fix whitespace
Date: Thu, 25 Dec 2014 03:06:35 +0000
Message-ID: <5463.patch.76976398f836@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463/commits/76976398f8367e13aa7a8dae4043ea509e37c9d8
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-defaults.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/haskell-defaults.nix b/pkgs/top-level/haskell-defaults.nix
index 80d850686afe..3030c15d73f7 100644
--- a/pkgs/top-level/haskell-defaults.nix
+++ b/pkgs/top-level/haskell-defaults.nix
@@ -246,7 +246,7 @@
       ghcPath = ../development/compilers/ghc/7.8.4.nix;
       ghcBinary = if stdenv.isDarwin then ghc783Binary else ghc742Binary;
       prefFun = self : super : super // {
-        ghc = let parent = packages_ghc784; in 
+        ghc = let parent = packages_ghc784; in
           callPackage ../development/compilers/ghcjs/wrapper.nix {
             ghc = parent.ghcjs // { inherit parent; };
           };
