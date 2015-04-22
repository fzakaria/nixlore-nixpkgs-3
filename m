From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix haskellng packages using ghc 7.6.3.
Date: Wed, 22 Apr 2015 02:43:07 +0000
Message-ID: <7510.patch.d08e9d6fc4bf@nixpkgs.nixlore.dev>
In-Reply-To: <7510@nixpkgs.nixlore.dev>
References: <7510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7510/commits/d08e9d6fc4bf2896509ba84be9295029c65a0879
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again an issue with xhtml that was missing in
compiler specific configuration.
---
 pkgs/development/haskell-modules/configuration-ghc-7.6.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.6.x.nix
index 0100aade358b..a47fdd3f6b9e 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.6.x.nix
@@ -32,6 +32,7 @@ self: super: {
   template-haskell = null;
   time = null;
   unix = null;
+  xhtml = null;
 
   # transformers is not a core library for this compiler.
   transformers = self.transformers_0_4_3_0;
