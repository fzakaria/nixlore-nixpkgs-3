From: =?utf-8?q?Guillaume_Mass=C3=A9?= <masgui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purescript test are broken
Date: Sat, 08 Aug 2015 13:47:24 +0000
Message-ID: <9167.patch.37fe0c1dcd1d@nixpkgs.nixlore.dev>
In-Reply-To: <9167@nixpkgs.nixlore.dev>
References: <9167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9167/commits/37fe0c1dcd1dc9a677fdc06a017c53cc71248ad8
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

at https://github.com/purescript/purescript/blob/v0.7.2/tests/Main.hs#L244
`callProcess "npm" ["install"]` will not find the package.json under tests/support
---
 pkgs/development/haskell-modules/hackage-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index f21e78a642e8..06cb1071ecb5 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -108276,6 +108276,7 @@ self: {
        sha256 = "0drx0n1ac0sjnma7c15hsld1n6rwwl7r8fzcdibk73k5pfyz9a6k";
        isLibrary = true;
        isExecutable = true;
+       doCheck = false; 
        libraryHaskellDepends = [
          aeson aeson-better-errors base bower-json boxes bytestring
          containers directory dlist filepath Glob language-javascript mtl
