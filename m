From: "dnhgff" <null@dnhgff.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-ng: (ghcjs) use allex and happy from ghc7101
Date: Thu, 09 Apr 2015 15:08:36 +0000
Message-ID: <7290.patch.e082a8f67ff0@nixpkgs.nixlore.dev>
In-Reply-To: <7290@nixpkgs.nixlore.dev>
References: <7290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7290/commits/e082a8f67ff07a7046828be4e76031e727161c05
X-GitHub-Login: itcowed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fixes #7264 (jumping on a suggestion made by @peti)
---
 pkgs/development/haskell-modules/configuration-ghcjs.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs.nix b/pkgs/development/haskell-modules/configuration-ghcjs.nix
index aad0da0604e3..7ddd3f5e1fb6 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs.nix
@@ -7,6 +7,10 @@ self: super: {
   # LLVM is not supported on this GHC; use the latest one.
   inherit (pkgs) llvmPackages;
 
+  # ghcjs can not build allex or happy, but we still can build libraries that
+  # use them for preprocessing.
+  inherit (pkgs.haskell-ng.packages.ghc7101) allex happy;
+
   jailbreak-cabal = pkgs.haskell-ng.packages.ghc7101.jailbreak-cabal;
 
   # Many packages fail with:
@@ -101,6 +105,7 @@ self: super: {
      mkDerivation {
        pname = "ghcjs-dom";
        version = "0.1.1.3";
+       configureFlags = [ "--flags=+ghcjs" ];
        sha256 = "0pdxb2s7fflrh8sbqakv0qi13jkn3d0yc32xhg2944yfjg5fvlly";
        buildDepends = [ base mtl text ghcjs-base ];
        description = "DOM library that supports both GHCJS and WebKitGTK";
