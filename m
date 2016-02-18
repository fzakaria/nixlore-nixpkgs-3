From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ghcjs: don't propagate Cabal to all packages
Date: Thu, 18 Feb 2016 08:28:30 +0000
Message-ID: <13093.patch.e6e997089178@nixpkgs.nixlore.dev>
In-Reply-To: <13093@nixpkgs.nixlore.dev>
References: <13093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13093/commits/e6e9970891781768d85a1c3005c2486b591723c7
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, we were compiling Setup.hs with ghcjs (instead of  ghc),
and that required that Cabal be available, otherwise the Setup.hs would
fail to compile.

Now that we are compiling Setup.hs with ghc, it's no longer necessary
to add Cabal as a dependency to all ghcjs packages.
---
 pkgs/development/haskell-modules/configuration-ghcjs.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs.nix b/pkgs/development/haskell-modules/configuration-ghcjs.nix
index dfdad72cd3d8..53da845210e2 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs.nix
@@ -21,13 +21,6 @@ self: super:
     '';
   });
 
-  mkDerivation = drv: super.mkDerivation (drv // {
-    # Need Cabal lib to be available.
-    libraryHaskellDepends = drv.libraryHaskellDepends
-      # Be careful not to end up in infinite recursion!
-      ++ pkgs.lib.optional (!(builtins.elem drv.pname ["Cabal" "hscolour"])) self.Cabal;
-  });
-
   # LLVM is not supported on this GHC; use the latest one.
   inherit (pkgs) llvmPackages;
 
