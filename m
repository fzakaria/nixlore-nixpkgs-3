From: "Jack Henahan" <jhenahan@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] configuration-ghc-8.4.x: bugfix
Date: Thu, 31 May 2018 20:34:14 +0000
Message-ID: <41333.patch.5165c683c9ce@nixpkgs.nixlore.dev>
In-Reply-To: <41333@nixpkgs.nixlore.dev>
References: <41333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41333/commits/5165c683c9ce8d57c0b134210d0beacd773e1610
X-GitHub-Login: jhenahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hoopl` is still a core library. It looks like this just didn't get copied over from the 8.2.x config. This prevents ghc84 from building.
---
 pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
index 55e80d7fb0c3..ac90e53cdc3d 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
@@ -23,6 +23,7 @@ self: super: {
   ghc-prim = null;
   ghci = null;
   haskeline = null;
+  hoopl = null;
   hpc = null;
   integer-gmp = null;
   mtl = null;
