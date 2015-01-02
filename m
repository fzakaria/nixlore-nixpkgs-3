From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Eliminate incorrect version checks from cabalJs
Date: Fri, 02 Jan 2015 19:28:30 +0000
Message-ID: <5533.patch.b1e967958e50@nixpkgs.nixlore.dev>
In-Reply-To: <5533@nixpkgs.nixlore.dev>
References: <5533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5533/commits/b1e967958e50b742fbc73270263d7e150590b462
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cabal/ghcjs.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/cabal/ghcjs.nix b/pkgs/build-support/cabal/ghcjs.nix
index 67c57482f3d5..3d12c3efb11b 100644
--- a/pkgs/build-support/cabal/ghcjs.nix
+++ b/pkgs/build-support/cabal/ghcjs.nix
@@ -6,14 +6,13 @@
 , enableSharedLibraries ? false
 , enableSharedExecutables ? false
 , enableStaticLibraries ? true
-, enableCheckPhase ? stdenv.lib.versionOlder "7.4" ghc.version
+, enableCheckPhase ? true
 , enableHyperlinkSource ? false
 , extension ? (self : super : {})
 }:
 
 let
   enableFeature         = stdenv.lib.enableFeature;
-  versionOlder          = stdenv.lib.versionOlder;
   optional              = stdenv.lib.optional;
   optionals             = stdenv.lib.optionals;
   optionalString        = stdenv.lib.optionalString;
@@ -156,9 +155,9 @@ in
               (enableFeature self.enableSplitObjs "split-objs")
               (enableFeature enableLibraryProfiling "library-profiling")
               (enableFeature true "shared")
-              (optional (versionOlder "7" ghc.version) (enableFeature self.enableStaticLibraries "library-vanilla"))
-              (optional (versionOlder "7.4" ghc.version) (enableFeature self.enableSharedExecutables "executable-dynamic"))
-              (optional (versionOlder "7" ghc.version) (enableFeature self.doCheck "tests"))
+              (enableFeature self.enableStaticLibraries "library-vanilla")
+              (enableFeature self.enableSharedExecutables "executable-dynamic")
+              (enableFeature self.doCheck "tests")
             ];
 
             # GHC needs the locale configured during the Haddock phase.
