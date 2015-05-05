From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] haskell-doctest: use version 0.11.0 when compiling with GHC 8.0.x
Date: Tue, 05 May 2015 10:08:13 +0000
Message-ID: <7701.patch.de613e08dc5e@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701/commits/de613e08dc5ef8dfc497bd3de59363dfccabfe42
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/sol/doctest/issues/125.
---
 pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
index f909336e669e..e39002b8dec4 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
@@ -49,4 +49,7 @@ self: super: {
   # Deviate from Stackage here to fix lots of builds.
   transformers-compat = super.transformers-compat_0_5_1_4;
 
+  # https://github.com/sol/doctest/issues/125
+  doctest = self.doctest_0_11_0;
+
 }
