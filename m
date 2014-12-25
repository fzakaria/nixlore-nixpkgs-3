From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/68] Add temporary workaround for https://github.com/NixOS/nixpkgs/issues/2689
Date: Thu, 25 Dec 2014 03:05:44 +0000
Message-ID: <5463.patch.17ce6ccef028@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463/commits/17ce6ccef028f2b6d4781823077df730ccd071f0
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-defaults.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/haskell-defaults.nix b/pkgs/top-level/haskell-defaults.nix
index 37db48d089ea..e79f6d9e25ee 100644
--- a/pkgs/top-level/haskell-defaults.nix
+++ b/pkgs/top-level/haskell-defaults.nix
@@ -25,6 +25,13 @@
     codex = super.codex.override { hackageDb = super.hackageDb.override { Cabal = self.Cabal_1_20_0_2; }; };
     MonadRandom = self.MonadRandom_0_1_13; # requires transformers >= 0.4.x
     mtl = self.mtl_2_1_2;
+    # Temporary workaround for https://github.com/NixOS/nixpkgs/issues/2689
+    cabal = if !pkgs.stdenv.isDarwin then super.cabal else super.cabal.override {
+      extension = self : super : {
+        noHaddock = true;
+        hyperlinkSource = false;
+      };
+    };
   };
 
   ghc763Prefs = self : super : ghc783Prefs self super // {
