From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] haskell/lib: Use --enable-debug-info instead of --ghc-options=-g.
Date: Sat, 15 Dec 2018 18:27:58 +0000
Message-ID: <52255.patch.58990361d526@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255/commits/58990361d52651226985266f2cf4b2cc9624a071
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more general, and makes it consistent with
the dwarf package set.
---
 pkgs/development/haskell-modules/lib.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
index 9f18db1e6e95..2b309e04fb69 100644
--- a/pkgs/development/haskell-modules/lib.nix
+++ b/pkgs/development/haskell-modules/lib.nix
@@ -203,10 +203,14 @@ rec {
    * This includes dontStrip.
    */
   enableDWARFDebugging = drv:
-   # -g: enables debugging symbols
+   # --enable-debug-info: enables debugging symbols
    # --disable-*-stripping: tell GHC not to strip resulting binaries
    # dontStrip: see above
-   appendConfigureFlag (dontStrip drv) "--ghc-options=-g --disable-executable-stripping --disable-library-stripping";
+   appendConfigureFlags (dontStrip drv) [
+     "--enable-debug-info=3"
+     "--disable-library-stripping"
+     "--disable-executable-stripping"
+   ];
 
   /* Create a source distribution tarball like those found on hackage,
      instead of building the package.
