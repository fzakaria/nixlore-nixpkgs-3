From: "Matthew Brown" <matt@ederoyd.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-protocol-buffers: only mark as broken for GHC 7.8.3
Date: Fri, 15 Aug 2014 10:11:27 +0000
Message-ID: <3606.patch.6276f13c0c6e@nixpkgs.nixlore.dev>
In-Reply-To: <3606@nixpkgs.nixlore.dev>
References: <3606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3606/commits/6276f13c0c6eac720b3fac74601959712a776243
X-GitHub-Login: ederoyd46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/protocol-buffers/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/haskell/protocol-buffers/default.nix b/pkgs/development/libraries/haskell/protocol-buffers/default.nix
index 8782fbb732de..a2cb0efcf74d 100644
--- a/pkgs/development/libraries/haskell/protocol-buffers/default.nix
+++ b/pkgs/development/libraries/haskell/protocol-buffers/default.nix
@@ -13,6 +13,6 @@ cabal.mkDerivation (self: {
     license = self.stdenv.lib.licenses.bsd3;
     platforms = self.ghc.meta.platforms;
     hydraPlatforms = self.stdenv.lib.platforms.none;
-    broken = true;
+    broken = self.stdenv.lib.versionOlder "7.7" self.ghc.version;
   };
 })
