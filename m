From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.ghc948.base16: jailbreak lower bound on base
Date: Fri, 18 Dec 2026 20:44:50 +0000
Message-ID: <604397.patch.bd1ef35e0178@nixpkgs.nixlore.dev>
In-Reply-To: <604397@nixpkgs.nixlore.dev>
References: <604397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604397/commits/bd1ef35e017869b84acb369ac8d475b290781f4d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required to get cabal2nix to build on GHC 9.4.8.

It seems like the lower bound has only been bumped, because testing in
CI has been bumped to 9.6+ - the code should still work with 9.4's base,
though.
---
 pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index e2fb10171718..c5280d660126 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -172,4 +172,5 @@ self: super: {
   # Too strict lower bound on base
   primitive-addr = doJailbreak super.primitive-addr;
   base64 = doJailbreak super.base64;
+  base16 = doJailbreak super.base16;
 }
