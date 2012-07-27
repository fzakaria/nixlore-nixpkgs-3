From: "Alexander Foremny" <alexanderforemny@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add package haskell-digestive-functors-snap
Date: Fri, 27 Jul 2012 05:32:37 +0000
Message-ID: <75.patch.a636d4b13a54@nixpkgs.nixlore.dev>
In-Reply-To: <75@nixpkgs.nixlore.dev>
References: <75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75/commits/a636d4b13a543758d3968b698a8a2528bd93b195
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add dependency haskell-digestive-functors.
---
 .../haskell/digestive-functors-snap/default.nix    | 14 ++++++++++++++
 .../haskell/digestive-functors/default.nix         | 14 ++++++++++++++
 pkgs/top-level/haskell-packages.nix                |  5 +++++
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/digestive-functors-snap/default.nix
 create mode 100644 pkgs/development/libraries/haskell/digestive-functors/default.nix

diff --git a/pkgs/development/libraries/haskell/digestive-functors-snap/default.nix b/pkgs/development/libraries/haskell/digestive-functors-snap/default.nix
new file mode 100644
index 000000000000..3d5725e603ff
--- /dev/null
+++ b/pkgs/development/libraries/haskell/digestive-functors-snap/default.nix
@@ -0,0 +1,14 @@
+{ cabal, digestiveFunctors, filepath, mtl, snapCore, text }:
+
+cabal.mkDerivation (self: {
+  pname = "digestive-functors-snap";
+  version = "0.5.0.0";
+  sha256 = "01lbd42rsryzqzra8ax22iw6c9fyv5az8q7dkdi6yyfxdq976l0x";
+  buildDepends = [ digestiveFunctors filepath mtl snapCore text ];
+  meta = {
+    homepage = "http://github.com/jaspervdj/digestive-functors";
+    description = "Snap backend for the digestive-functors library";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/development/libraries/haskell/digestive-functors/default.nix b/pkgs/development/libraries/haskell/digestive-functors/default.nix
new file mode 100644
index 000000000000..d6d4710f3060
--- /dev/null
+++ b/pkgs/development/libraries/haskell/digestive-functors/default.nix
@@ -0,0 +1,14 @@
+{ cabal, mtl, text }:
+
+cabal.mkDerivation (self: {
+  pname = "digestive-functors";
+  version = "0.5.0.2";
+  sha256 = "1phakcljl6ri2p9lfzjnn001jw0inyxa5zd7lp2k9lhq1yq0byb0";
+  buildDepends = [ mtl text ];
+  meta = {
+    homepage = "http://github.com/jaspervdj/digestive-functors";
+    description = "A practical formlet library";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 181771de2898..1e4016f9ded6 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -624,6 +624,11 @@ let result = let callPackage = x : y : modifyPrio (newScope result.final x y);
     inherit (pkgs) zlib;
   };
 
+  digestiveFunctors = callPackage ../development/libraries/haskell/digestive-functors {};
+
+
+  digestiveFunctorsSnap = callPackage ../development/libraries/haskell/digestive-functors-snap {};
+
   dimensional = callPackage ../development/libraries/haskell/dimensional {};
 
   directoryTree = callPackage ../development/libraries/haskell/directory-tree {};
