From: "Eric Wolf" <ericwolf42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc-8.0.2: Fix #44987
Date: Tue, 14 Aug 2018 06:31:20 +0000
Message-ID: <45014.patch.23e03922f382@nixpkgs.nixlore.dev>
In-Reply-To: <45014@nixpkgs.nixlore.dev>
References: <45014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45014/commits/23e03922f382f79f94236a5425e8658069cd627c
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-env -f '<nixpkgs>' -qaP -A haskell.packages.ghc802

will run again, but the packages depending on ghc-compact will still not
build, as they have a constrain on base >= 4.10 and ghc 8.0.2 has base
4.9.1.0
---
 pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
index 1a4638c51e15..f475512a8dab 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
@@ -19,6 +19,7 @@ self: super: {
   filepath = null;
   ghc-boot = null;
   ghc-boot-th = null;
+  ghc-compact = null;
   ghc-prim = null;
   ghci = null;
   haskeline = null;
