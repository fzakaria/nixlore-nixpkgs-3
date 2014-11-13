From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colors: fix haskell package
Date: Thu, 13 Nov 2014 14:55:45 +0000
Message-ID: <4975.patch.bae3b106ca1e@nixpkgs.nixlore.dev>
In-Reply-To: <4975@nixpkgs.nixlore.dev>
References: <4975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4975/commits/bae3b106ca1e608388391c5f25f5ca31dafa6bea
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/colors/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/haskell/colors/default.nix b/pkgs/development/libraries/haskell/colors/default.nix
index 09448507a734..f5523a5a2b52 100644
--- a/pkgs/development/libraries/haskell/colors/default.nix
+++ b/pkgs/development/libraries/haskell/colors/default.nix
@@ -12,6 +12,6 @@ cabal.mkDerivation (self: {
     description = "A type for colors";
     license = self.stdenv.lib.licenses.bsd3;
     platforms = self.ghc.meta.platforms;
-    maintainers = self.stdenv.lib.maintainers; [ fuuzetsu ];
+    maintainers = with self.stdenv.lib.maintainers; [ fuuzetsu ];
   };
 })
