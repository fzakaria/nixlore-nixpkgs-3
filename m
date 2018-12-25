From: "Doug Beardsley" <mightybyte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Overrides can be passed to callHackageDirect
Date: Tue, 25 Dec 2018 17:28:34 +0000
Message-ID: <52848.patch.0cb5b013c01d@nixpkgs.nixlore.dev>
In-Reply-To: <52848@nixpkgs.nixlore.dev>
References: <52848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52848/commits/0cb5b013c01d52b56b1c6b7f5d6b15dd48ea9034
X-GitHub-Login: mightybyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/make-package-set.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 0160a72cecdf..b4cd7fee311b 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -185,7 +185,7 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
       in self.callCabal2nix pkg (pkgs.fetchzip {
            url = "http://hackage.haskell.org/package/${pkgver}/${pkgver}.tar.gz";
            inherit sha256;
-         }) {};
+         });
 
     # Creates a Haskell package from a source package by calling cabal2nix on the source.
     callCabal2nixWithOptions = name: src: extraCabal2nixOptions: args:
