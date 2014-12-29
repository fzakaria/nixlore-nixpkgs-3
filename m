From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] elm-make: re-generate with cabal2nix
Date: Mon, 29 Dec 2014 00:27:11 +0000
Message-ID: <5496.patch.70cfd7538212@nixpkgs.nixlore.dev>
In-Reply-To: <5496@nixpkgs.nixlore.dev>
References: <5496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5496/commits/70cfd7538212a4efc29862b8dd7b77596bc684f6
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index e1f1fadc31be..6e8eec2c777a 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -767,7 +767,9 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   elmCompiler = callPackage ../development/compilers/elm/elm-compiler.nix {};
 
-  elmMake = callPackage ../development/compilers/elm/elm-make.nix {};
+  elmMake = callPackage ../development/compilers/elm/elm-make.nix {
+    optparseApplicative = self.optparseApplicative_0_10_0;
+  };
 
   elmPackage = callPackage ../development/compilers/elm/elm-package.nix {};
 
