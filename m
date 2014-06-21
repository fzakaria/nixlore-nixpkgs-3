From: "Aycan iRiCAN" <iricanaycan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Moved package overrides from haskell-packages.nix to haskell-defaults.nix.
Date: Sat, 21 Jun 2014 13:39:30 +0000
Message-ID: <3035.patch.88050e4a41b8@nixpkgs.nixlore.dev>
In-Reply-To: <3035@nixpkgs.nixlore.dev>
References: <3035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3035/commits/88050e4a41b8dc140d307f52375e34e66f4d5268
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-defaults.nix |  5 +++++
 pkgs/top-level/haskell-packages.nix | 20 +++++---------------
 2 files changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/top-level/haskell-defaults.nix b/pkgs/top-level/haskell-defaults.nix
index beeee5663dc0..652a826e95a9 100644
--- a/pkgs/top-level/haskell-defaults.nix
+++ b/pkgs/top-level/haskell-defaults.nix
@@ -44,6 +44,11 @@
     haddock = self.haddock_2_13_2;
     modularArithmetic = null;           # requires base >= 4.7
     pipesBinary = super.pipesBinary.override { binary = self.binary_0_7_2_1; };
+    rank1dynamic = super.rank1dynamic.override { binary = self.binary_0_7_2_1; };
+    networkTransport = super.networkTransport.override { binary = self.binary_0_7_2_1; };
+    networkTransportTcp = super.networkTransportTcp.override { binary = self.binary_0_7_2_1; };
+    distributedStatic = super.distributedStatic.override { binary = self.binary_0_7_2_1; };
+    distributedProcess = super.distributedProcess.override { binary = self.binary_0_7_2_1; };
     singletons = null;                  # requires base >= 4.7
     vty_5_1_0 = super.vty_5_1_0.override { cabal = self.cabal.override { Cabal = self.Cabal_1_18_1_3; }; };
     transformers = self.transformers_0_3_0_0; # core packagen in ghc > 7.6.x
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 07ba23323359..73d5f060f354 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -635,13 +635,9 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   directoryTree = callPackage ../development/libraries/haskell/directory-tree {};
 
-  distributedStatic = callPackage ../development/libraries/haskell/distributed-static {
-    binary = self.binary_0_7_2_1;
-  };
+  distributedStatic = callPackage ../development/libraries/haskell/distributed-static {};
   
-  distributedProcess = callPackage ../development/libraries/haskell/distributed-process {
-    binary = self.binary_0_7_2_1;
-  };
+  distributedProcess = callPackage ../development/libraries/haskell/distributed-process {};
 
   distributive = callPackage ../development/libraries/haskell/distributive {};
 
@@ -1579,13 +1575,9 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   networkSimple = callPackage ../development/libraries/haskell/network-simple { };
 
-  networkTransport = callPackage ../development/libraries/haskell/network-transport {
-    binary = self.binary_0_7_2_1;
-  };
+  networkTransport = callPackage ../development/libraries/haskell/network-transport {};
 
-  networkTransportTcp = callPackage ../development/libraries/haskell/network-transport-tcp {
-    binary = self.binary_0_7_2_1;
-  };
+  networkTransportTcp = callPackage ../development/libraries/haskell/network-transport-tcp {};
 
   networkTransportTests = callPackage ../development/libraries/haskell/network-transport-tests {};
 
@@ -1844,9 +1836,7 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   randomShuffle = callPackage ../development/libraries/haskell/random-shuffle {};
 
-  rank1dynamic = callPackage ../development/libraries/haskell/rank1dynamic {
-    binary = self.binary_0_7_2_1;
-  };
+  rank1dynamic = callPackage ../development/libraries/haskell/rank1dynamic {};
 
   ranges = callPackage ../development/libraries/haskell/ranges {};
 
