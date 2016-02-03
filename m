From: "Erik Rybakken" <erik.rybakken@math.ntnu.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell-miniball: fix package by adding the missing pkgs.miniball dependency
Date: Wed, 03 Feb 2016 17:41:22 +0000
Message-ID: <12805.patch.3333a9edab99@nixpkgs.nixlore.dev>
In-Reply-To: <12805@nixpkgs.nixlore.dev>
References: <12805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12805/commits/3333a9edab990e13ec38c3b17e305ce53787e6eb
X-GitHub-Login: erikryb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1f746802c7b0..bbf98df8079f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -840,6 +840,9 @@ self: super: {
   configurator = dontCheck super.configurator;
 
   # The cabal files for these libraries do not list the required system dependencies.
+  miniball = overrideCabal super.miniball (drv: {
+    librarySystemDepends = [ pkgs.miniball ];
+  });
   SDL-image = overrideCabal super.SDL-image (drv: {
     librarySystemDepends = [ pkgs.SDL pkgs.SDL_image ] ++ drv.librarySystemDepends or [];
   });
