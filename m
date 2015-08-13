From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell: partially revert marking Elm packages as broken
Date: Thu, 13 Aug 2015 12:41:36 +0000
Message-ID: <9233.patch.43cba717d230@nixpkgs.nixlore.dev>
In-Reply-To: <9233@nixpkgs.nixlore.dev>
References: <9233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9233/commits/43cba717d2309e37dbfc1da482f6d7f587e63d57
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/9233#issuecomment-131596192
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3c0e03095ce7..6423b0726d47 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -910,12 +910,9 @@ self: super: {
 
   # Elm is no longer actively maintained on Hackage: https://github.com/NixOS/nixpkgs/pull/9233.
   Elm = markBroken super.Elm;
-  elm-bridge = markBroken super.elm-bridge;
   elm-build-lib = markBroken super.elm-build-lib;
   elm-compiler = markBroken super.elm-compiler;
-  elm-core-sources = markBroken super.elm-core-sources;
   elm-get = markBroken super.elm-get;
-  elm-init = markBroken super.elm-init;
   elm-make = markBroken super.elm-make;
   elm-package = markBroken super.elm-package;
   elm-reactor = markBroken super.elm-reactor;
