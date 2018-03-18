From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rust121bin: 1.21.0 -> 1.24.0
Date: Sun, 18 Mar 2018 12:03:36 +0000
Message-ID: <37313.patch.30e84fac55ef@nixpkgs.nixlore.dev>
In-Reply-To: <37313@nixpkgs.nixlore.dev>
References: <37313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37313/commits/30e84fac55ef972178c9fc624e4cccf037654a6a
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also renamed to rust124bin
---
 .../development/compilers/rust/1.21.0-bin.nix | 40 -------------------
 .../development/compilers/rust/1.24.0-bin.nix | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 ++--
 3 files changed, 44 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/development/compilers/rust/1.21.0-bin.nix
 create mode 100644 pkgs/development/compilers/rust/1.24.0-bin.nix

diff --git a/pkgs/development/compilers/rust/1.21.0-bin.nix b/pkgs/development/compilers/rust/1.21.0-bin.nix
deleted file mode 100644
index 7025786cad80..000000000000
--- a/pkgs/development/compilers/rust/1.21.0-bin.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ stdenv, fetchurl, makeWrapper, buildRustPackage, cacert, zlib, curl }:
-
-let
-  platform =
-    if stdenv.system == "i686-linux"
-    then "i686-unknown-linux-gnu"
-    else if stdenv.system == "x86_64-linux"
-    then "x86_64-unknown-linux-gnu"
-    else if stdenv.system == "i686-darwin"
-    then "i686-apple-darwin"
-    else if stdenv.system == "x86_64-darwin"
-    then "x86_64-apple-darwin"
-    else throw "missing bootstrap url for platform ${stdenv.system}";
-
-  # fetch hashes by patching print-hashes.sh to not use the "$DATE" variable
-  # then running `print-hashes.sh 1.16.0`
-  bootstrapHash =
-    if stdenv.system == "i686-linux"
-    then "b7caed0f602cdb8ef22e0bfa9125a65bec411e15c0b8901d937e43303ec7dbee"
-    else if stdenv.system == "x86_64-linux"
-    then "b41e70e018402bc04d02fde82f91bea24428e6be432f0df12ac400cfb03108e8"
-    else if stdenv.system == "i686-darwin"
-    then "c8b0fabeebcde66b683f3a871187e614e07305adda414c2862cb332aecb2b3bf"
-    else if stdenv.system == "x86_64-darwin"
-    then "75a7f4bd7c72948030bb9e421df27e8a650dea826fb5b836cf59d23d6f985a0d"
-    else throw "missing bootstrap hash for platform ${stdenv.system}";
-
-  src = fetchurl {
-     url = "https://static.rust-lang.org/dist/rust-${version}-${platform}.tar.gz";
-     sha256 = bootstrapHash;
-  };
-
-  # Note: the version  MUST be one version prior to the version we're
-  # building
-  version = "1.21.0";
-in import ./binaryBuild.nix
-  { inherit stdenv fetchurl makeWrapper cacert zlib buildRustPackage curl;
-    inherit version src platform;
-    versionType = "binary";
-  }
diff --git a/pkgs/development/compilers/rust/1.24.0-bin.nix b/pkgs/development/compilers/rust/1.24.0-bin.nix
new file mode 100644
index 000000000000..44b9f3c99d86
--- /dev/null
+++ b/pkgs/development/compilers/rust/1.24.0-bin.nix
@@ -0,0 +1,40 @@
+{ stdenv, fetchurl, makeWrapper, buildRustPackage, cacert, zlib, curl }:
+
+let
+  platform =
+    if stdenv.system == "i686-linux"
+    then "i686-unknown-linux-gnu"
+    else if stdenv.system == "x86_64-linux"
+    then "x86_64-unknown-linux-gnu"
+    else if stdenv.system == "i686-darwin"
+    then "i686-apple-darwin"
+    else if stdenv.system == "x86_64-darwin"
+    then "x86_64-apple-darwin"
+    else throw "missing bootstrap url for platform ${stdenv.system}";
+
+  # fetch hashes by patching print-hashes.sh to not use the "$DATE" variable
+  # then running `print-hashes.sh 1.16.0`
+  bootstrapHash =
+    if stdenv.system == "i686-linux"
+    then "ad62f9bb1d9722d32de61d7f610c5ac1385cc6b29609f9b8a84027e4c3e44d62"
+    else if stdenv.system == "x86_64-linux"
+    then "336cf7af6c857cdaa110e1425719fa3a1652351098dc73f156e5bf02ed86443c"
+    else if stdenv.system == "i686-darwin"
+    then "1223e885d388eff0e0acb4ca71b6b6fa64929c83354bacc1a36185bc38527e94"
+    else if stdenv.system == "x86_64-darwin"
+    then "1aecba7cab4bc1a9e0e931c04aa00849e930b567d243da7b676ede8f527a2992"
+    else throw "missing bootstrap hash for platform ${stdenv.system}";
+
+  src = fetchurl {
+     url = "https://static.rust-lang.org/dist/rust-${version}-${platform}.tar.gz";
+     sha256 = bootstrapHash;
+  };
+
+  # Note: the version  MUST be one version prior to the version we're
+  # building
+  version = "1.24.0";
+in import ./binaryBuild.nix
+  { inherit stdenv fetchurl makeWrapper cacert zlib buildRustPackage curl;
+    inherit version src platform;
+    versionType = "binary";
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a118ed75d353..63174b9b44dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6165,9 +6165,9 @@ with pkgs;
     inherit (llvmPackages_4) llvm;
   };
 
-  rust121bin = lowPrio (callPackage ../development/compilers/rust/1.21.0-bin.nix {
+  rust124bin = lowPrio (callPackage ../development/compilers/rust/1.24.0-bin.nix {
      buildRustPackage = callPackage ../build-support/rust {
-       rust = rust121bin;
+       rust = rust124bin;
      };
   });
   rustBeta = lowPrio (recurseIntoAttrs (callPackage ../development/compilers/rust/beta.nix {}));
@@ -14552,8 +14552,8 @@ with pkgs;
       python = python2;
       gnused = gnused_422;
       icu = icu59;
-      cargo = rust121bin.cargo;
-      rustc = rust121bin.rustc;
+      cargo = rust124bin.cargo;
+      rustc = rust124bin.rustc;
     };
   });
 
