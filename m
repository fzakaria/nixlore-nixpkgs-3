From: "Cray Elliott" <MP2E@archlinux.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add haskellngPackages.cabal2nix missing dependencies
Date: Fri, 16 Jan 2015 05:06:50 +0000
Message-ID: <5800.patch.db85ee9e7772@nixpkgs.nixlore.dev>
In-Reply-To: <5800@nixpkgs.nixlore.dev>
References: <5800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5800/commits/db85ee9e7772c3b56ed327588b34308ddf54743d
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added QuickCheck, deepseq-generics and hspec
---
 pkgs/development/haskell-modules/configuration-common.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c32778e4f430..7fd4ec1b3337 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -131,9 +131,10 @@ self: super: {
     isLibrary = false;
     isExecutable = true;
     buildDepends = with self; [
-      aeson base bytestring Cabal containers deepseq directory filepath
-      hackage-db monad-par monad-par-extras mtl pretty process
-      regex-posix SHA split transformers utf8-string
+      aeson base bytestring Cabal containers deepseq deepseq-generics
+      directory filepath hackage-db hspec monad-par monad-par-extras
+      mtl pretty process regex-posix SHA split transformers
+      utf8-string QuickCheck
     ];
     testDepends = with self; [ base doctest ];
     homepage = "http://github.com/NixOS/cabal2nix";
