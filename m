From: "Rehno Lindeque" <errantkid@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yi-fuzzy-open: fix missing -XFlexibleContexts on ghc-7.10.x
Date: Fri, 28 Aug 2015 22:41:00 +0000
Message-ID: <9503.patch.de4bc40b86d3@nixpkgs.nixlore.dev>
In-Reply-To: <9503@nixpkgs.nixlore.dev>
References: <9503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9503/commits/de4bc40b86d330e5be3573b1d0c05544f89c27b9
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
index 28092f8d886f..12c999dd1591 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
@@ -271,4 +271,7 @@ self: super: {
   # https://github.com/DanielG/cabal-helper/issues/10
   cabal-helper = dontCheck super.cabal-helper;
 
+  # https://github.com/yi-editor/yi-fuzzy-open/issues/3
+  yi-fuzzy-open = dontHaddock (appendConfigureFlag super.yi-fuzzy-open "--ghc-option=-XFlexibleContexts");
+
 }
