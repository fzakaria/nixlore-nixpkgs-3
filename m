From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] haskell-configuration-ghc-7.9.x: we can use a doctest release version now
Date: Sat, 17 Jan 2015 11:00:52 +0000
Message-ID: <5812.patch.fecd28070852@nixpkgs.nixlore.dev>
In-Reply-To: <5812@nixpkgs.nixlore.dev>
References: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812/commits/fecd280708526f7392ec3ee31463d91f698feb2d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-ghc-7.9.x.nix               | 27 -------------------
 1 file changed, 27 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.9.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.9.x.nix
index 19b063686b6d..b9940a712992 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.9.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.9.x.nix
@@ -99,30 +99,3 @@ self: super: {
   extra = dontCheck super.extra;
 
 }
-// {
-  # Not on Hackage yet.
-  doctest = self.mkDerivation {
-    pname = "doctest";
-    version = "0.9.11.1";
-    src = pkgs.fetchgit {
-      url = "git://github.com/sol/doctest.git";
-      sha256 = "a01ced437f5d733f916dc62ea6a67e0e5d275164ba317da33245cf9374f23925";
-      rev = "c85fdaaa92d1f0334d835254d63bdc30f7077387";
-    };
-    isLibrary = true;
-    isExecutable = true;
-    doCheck = false;
-    buildDepends = with self; [
-      base deepseq directory filepath ghc ghc-paths process syb
-      transformers
-    ];
-    testDepends = with self; [
-      base base-compat deepseq directory filepath ghc ghc-paths hspec
-      HUnit process QuickCheck setenv silently stringbuilder syb
-      transformers
-    ];
-    homepage = "https://github.com/sol/doctest#readme";
-    description = "Test interactive Haskell examples";
-    license = pkgs.stdenv.lib.licenses.mit;
-  };
-}
