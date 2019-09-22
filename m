From: "Guillaume Bouchard" <guillaume.bouchard@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.MemoTrie: remove dontCheck and dontHaddock overrides.
Date: Sun, 22 Sep 2019 09:14:37 +0000
Message-ID: <69246.patch.3ac75161ffbb@nixpkgs.nixlore.dev>
In-Reply-To: <69246@nixpkgs.nixlore.dev>
References: <69246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69246/commits/3ac75161ffbbd64cfc03c9325d6b4990bed91e46
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works fine with (at least):
  - haskellPackages.MemoTrie
  - haskellPackages.ghc844.MemoTrie
---
 pkgs/development/haskell-modules/configuration-common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index dde4092327b8..1af635ace2a9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -327,7 +327,6 @@ self: super: {
   lvmrun = disableHardening (dontCheck super.lvmrun) ["format"];
   matplotlib = dontCheck super.matplotlib;
   memcache = dontCheck super.memcache;
-  MemoTrie = dontHaddock (dontCheck super.MemoTrie);
   metrics = dontCheck super.metrics;
   milena = dontCheck super.milena;
   modular-arithmetic = dontCheck super.modular-arithmetic; # tests require a very old Glob (0.7.*)
