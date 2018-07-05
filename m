From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fixup! haskell: Split boot libraries into individual outputs
Date: Thu, 05 Jul 2018 13:41:26 +0000
Message-ID: <43070.patch.b17b3b6d6dfe@nixpkgs.nixlore.dev>
In-Reply-To: <43070@nixpkgs.nixlore.dev>
References: <43070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43070/commits/b17b3b6d6dfe850cad90ffc50792a59a66b1287e
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/make-package-set.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 5292de8959e5..0fccf832819c 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -158,7 +158,10 @@ let
       '';
     });
 
-in genAttrs (ghc.passthru.bootPackages or []) (name: ghc."${haskellLib.toOutputName name}") //
+  extractBootPackage = ghc: name:
+    ghc."${haskellLib.toOutputName name}" // { isHaskellLibrary = true; };
+
+in genAttrs (ghc.bootPackages or []) (extractBootPackage ghc) //
 
    package-set { inherit pkgs stdenv callPackage; } self // {
 
