From: "Alexander Foremny" <aforemny@nomath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix haskell-language-ecmasrcript
Date: Thu, 14 Nov 2013 18:40:00 +0000
Message-ID: <1214.patch.befb2d5f39e4@nixpkgs.nixlore.dev>
In-Reply-To: <1214@nixpkgs.nixlore.dev>
References: <1214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1214/commits/befb2d5f39e47d4e431d65933d2d6992818fca15
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/language-ecmascript/default.nix         | 1 +
 pkgs/top-level/haskell-packages.nix                           | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/haskell/language-ecmascript/default.nix b/pkgs/development/libraries/haskell/language-ecmascript/default.nix
index 8fc147191ada..3940f0bd28d8 100644
--- a/pkgs/development/libraries/haskell/language-ecmascript/default.nix
+++ b/pkgs/development/libraries/haskell/language-ecmascript/default.nix
@@ -4,6 +4,7 @@
 }:
 
 cabal.mkDerivation (self: {
+  doCheck = false;
   pname = "language-ecmascript";
   version = "0.15.2";
   sha256 = "1iszs9f2jryddcz36a6anfyfxpwjhzn49xjqvnd5m6rjdq6y403w";
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 22257a81f951..5c203307e10f 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1371,7 +1371,9 @@ let result = let callPackage = x : y : modifyPrio (newScope result.finalReturn x
 
   languageCQuote = callPackage ../development/libraries/haskell/language-c-quote {};
 
-  languageEcmascript = callPackage ../development/libraries/haskell/language-ecmascript {};
+  languageEcmascript = callPackage ../development/libraries/haskell/language-ecmascript {
+    QuickCheck = with self; QuickCheck_2_5_1_1;
+  };
 
   languageJava = callPackage ../development/libraries/haskell/language-java {};
 
