From: "James Smith" <james@schoolshape.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix purescript_0_10_1 package, fixes #20240
Date: Tue, 15 Nov 2016 23:29:01 +0000
Message-ID: <20452.patch.6c05e2d7128b@nixpkgs.nixlore.dev>
In-Reply-To: <20452@nixpkgs.nixlore.dev>
References: <20452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20452/commits/6c05e2d7128ba61d83bceb6996970abaf373a042
X-GitHub-Login: jazmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 37bc19a2b21e..232491c7d6d0 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -589,6 +589,7 @@ self: super: {
   # Tests attempt to use NPM to install from the network into
   # /homeless-shelter. Disabled.
   purescript = dontCheck super.purescript;
+  purescript_0_10_1 = dontCheck super.purescript_0_10_1;
 
   # https://github.com/tych0/xcffib/issues/37
   xcffib = dontCheck super.xcffib;
