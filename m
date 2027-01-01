From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] groff-full: fix eqn2graph, pic2graph and grap2graph
Date: Fri, 01 Jan 2027 20:03:06 +0000
Message-ID: <610262.patch.ef4db5112e4b@nixpkgs.nixlore.dev>
In-Reply-To: <610262@nixpkgs.nixlore.dev>
References: <610262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610262/commits/ef4db5112e4ba0a9461cff0b80e50aa6dae85079
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Id48302673886004a08cce29c8ddbdf416a6a6964
---
 pkgs/by-name/gr/groff-full/package.nix |  1 +
 pkgs/by-name/gr/groff/package.nix      | 13 +++++++++++++
 2 files changed, 14 insertions(+)

diff --git a/pkgs/by-name/gr/groff-full/package.nix b/pkgs/by-name/gr/groff-full/package.nix
index 63f6e4a76b01..b094c6143a76 100644
--- a/pkgs/by-name/gr/groff-full/package.nix
+++ b/pkgs/by-name/gr/groff-full/package.nix
@@ -9,6 +9,7 @@ groff.override (
     enableIconv = true;
     enableLibuchardet = true;
     enableUrwFonts = true;
+    enableGraphTools = true;
   }
   // removeAttrs args [ "groff" ]
 )
diff --git a/pkgs/by-name/gr/groff/package.nix b/pkgs/by-name/gr/groff/package.nix
index d5485e2830ab..6a947c65cbfc 100644
--- a/pkgs/by-name/gr/groff/package.nix
+++ b/pkgs/by-name/gr/groff/package.nix
@@ -19,6 +19,9 @@
   enableLibuchardet ? false,
   libuchardet, # for detecting input file encoding in preconv(1)
   enableUrwFonts ? false,
+  enableGraphTools ? false,
+  imagemagick,
+  graplang, # for eqn2graph, pic2graph and grap2graph
   buildPackages,
   autoreconfHook,
   pkg-config,
@@ -38,6 +41,11 @@ let
     buildPackages.groff
     (lib.getOutput "perl" buildPackages.groff)
   ];
+  graphToolsBinPath = lib.makeBinPath [
+    imagemagick
+    ghostscript
+    graplang
+  ];
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "groff";
@@ -185,6 +193,11 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput lib/groff/grog $perl
 
     find $perl/ -type f -print0 | xargs --null sed -i 's|${buildPackages.perl}|${perl}|'
+  ''
+  + lib.optionalString enableGraphTools ''
+    # We can't use wrapProgram here, as the scripts derive their name from $0.
+    sed -i "2i export PATH=$out/bin:${graphToolsBinPath}:\$PATH" \
+      $out/bin/{eqn2graph,pic2graph,grap2graph}
   '';
 
   meta = {
