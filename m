From: "Oliver Charles" <ollie@ocharles.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.digestiveFunctors: Do not jailbreak
Date: Mon, 17 Feb 2014 10:24:17 +0000
Message-ID: <1762.patch.b6f512a12b34@nixpkgs.nixlore.dev>
In-Reply-To: <1762@nixpkgs.nixlore.dev>
References: <1762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1762/commits/b6f512a12b34c73d4387eea33bbe7cab257eb298
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/digestive-functors/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/haskell/digestive-functors/default.nix b/pkgs/development/libraries/haskell/digestive-functors/default.nix
index 4abea9429a5b..201afbef5033 100644
--- a/pkgs/development/libraries/haskell/digestive-functors/default.nix
+++ b/pkgs/development/libraries/haskell/digestive-functors/default.nix
@@ -11,11 +11,11 @@ cabal.mkDerivation (self: {
     HUnit mtl QuickCheck testFramework testFrameworkHunit
     testFrameworkQuickcheck2 text time
   ];
-  jailbreak = true;
   meta = {
     homepage = "http://github.com/jaspervdj/digestive-functors";
     description = "A practical formlet library";
     license = self.stdenv.lib.licenses.bsd3;
     platforms = self.ghc.meta.platforms;
+    maintainers = [ self.stdenv.lib.maintainers.ocharles ];
   };
 })
