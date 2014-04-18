From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell-cabal-bounds: avoid rebuild of Cabal
Date: Fri, 18 Apr 2014 13:49:57 +0000
Message-ID: <2311.patch.e914f157288d@nixpkgs.nixlore.dev>
In-Reply-To: <2311@nixpkgs.nixlore.dev>
References: <2311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2311/commits/e914f157288dea280431e80e99e3bf7892601187
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 3eec6e54b098..dc39671fc765 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -3067,7 +3067,9 @@ let result = let callPackage = x : y : modifyPrio (newScope result.finalReturn x
   cabalDelete = callPackage ../development/tools/haskell/cabal-delete {};
 
   cabalBounds = callPackage ../development/tools/haskell/cabal-bounds {
-    Cabal = self.Cabal_1_18_1_3;
+    Cabal = if pkgs.stdenv.lib.versionAtLeast "7.8" ghc.version
+              then null
+              else self.Cabal_1_18_1_3;
   };
 
   cabalDev = callPackage ../development/tools/haskell/cabal-dev {};
