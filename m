From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/30] cachix: it's no longer necessary to add boost manually
Date: Sat, 28 Sep 2019 18:13:03 +0000
Message-ID: <69886.patch.f29e3b72df43@nixpkgs.nixlore.dev>
In-Reply-To: <69886@nixpkgs.nixlore.dev>
References: <69886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69886/commits/f29e3b72df43d72d57de3a81228daa615798ffa3
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index feebec7d2dc0..5336cb86d62d 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -94,8 +94,7 @@ self: super: builtins.intersectAttrs super {
   # Won't find it's header files without help.
   sfml-audio = appendConfigureFlag super.sfml-audio "--extra-include-dirs=${pkgs.openal}/include/AL";
 
-  # cachix needs boost_context dur to Nix, until boost has multiple outputs this is the easiest
-  cachix = addBuildTools (enableSeparateBinOutput super.cachix) [pkgs.boost];
+  cachix = enableSeparateBinOutput super.cachix;
 
   niv = enableSeparateBinOutput super.niv;
 
