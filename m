From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rust119bin: 1.19.0 -> 1.21.0
Date: Wed, 31 Jan 2018 02:19:38 +0000
Message-ID: <34437.patch.491b77599cae@nixpkgs.nixlore.dev>
In-Reply-To: <34437@nixpkgs.nixlore.dev>
References: <34437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34437/commits/491b77599cae3b6a93b8520d1bd8b2f9d9f34065
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also renamed to rust121bin
---
 .../development/compilers/rust/1.19.0-bin.nix | 40 -------------------
 .../development/compilers/rust/1.21.0-bin.nix | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 ++--
 3 files changed, 44 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/development/compilers/rust/1.19.0-bin.nix
 create mode 100644 pkgs/development/compilers/rust/1.21.0-bin.nix

diff --git a/pkgs/development/compilers/rust/1.19.0-bin.nix b/pkgs/development/compilers/rust/1.19.0-bin.nix
deleted file mode 100644
index 4876cc026ef6..000000000000
--- a/pkgs/development/compilers/rust/1.19.0-bin.nix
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
-    then "657b78f3c1a1b4412e12f7278e20cc318022fa276a58f0d38a0d15b515e39713"
-    else if stdenv.system == "x86_64-linux"
-    then "30ff67884464d32f6bbbde4387e7557db98868e87fb2afbb77c9b7716e3bff09"
-    else if stdenv.system == "i686-darwin"
-    then "bdfd2189245dc5764c9f26bdba1429c2bf9d57477d8e6e3f0ba42ea0dc63edeb"
-    else if stdenv.system == "x86_64-darwin"
-    then "5c668fb60a3ba3e97dc2cb8967fc4bb9422b629155284dcb89f94d116bb17820"
-    else throw "missing bootstrap hash for platform ${stdenv.system}";
-
-  src = fetchurl {
-     url = "https://static.rust-lang.org/dist/rust-${version}-${platform}.tar.gz";
-     sha256 = bootstrapHash;
-  };
-
-  # Note: the version  MUST be one version prior to the version we're
-  # building
-  version = "1.19.0";
-in import ./binaryBuild.nix
-  { inherit stdenv fetchurl makeWrapper cacert zlib buildRustPackage curl;
-    inherit version src platform;
-    versionType = "binary";
-  }
diff --git a/pkgs/development/compilers/rust/1.21.0-bin.nix b/pkgs/development/compilers/rust/1.21.0-bin.nix
new file mode 100644
index 000000000000..7025786cad80
--- /dev/null
+++ b/pkgs/development/compilers/rust/1.21.0-bin.nix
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
+    then "b7caed0f602cdb8ef22e0bfa9125a65bec411e15c0b8901d937e43303ec7dbee"
+    else if stdenv.system == "x86_64-linux"
+    then "b41e70e018402bc04d02fde82f91bea24428e6be432f0df12ac400cfb03108e8"
+    else if stdenv.system == "i686-darwin"
+    then "c8b0fabeebcde66b683f3a871187e614e07305adda414c2862cb332aecb2b3bf"
+    else if stdenv.system == "x86_64-darwin"
+    then "75a7f4bd7c72948030bb9e421df27e8a650dea826fb5b836cf59d23d6f985a0d"
+    else throw "missing bootstrap hash for platform ${stdenv.system}";
+
+  src = fetchurl {
+     url = "https://static.rust-lang.org/dist/rust-${version}-${platform}.tar.gz";
+     sha256 = bootstrapHash;
+  };
+
+  # Note: the version  MUST be one version prior to the version we're
+  # building
+  version = "1.21.0";
+in import ./binaryBuild.nix
+  { inherit stdenv fetchurl makeWrapper cacert zlib buildRustPackage curl;
+    inherit version src platform;
+    versionType = "binary";
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc4492a2f41b..a0c23f08da71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6161,9 +6161,9 @@ with pkgs;
     inherit (llvmPackages_4) llvm;
   };
 
-  rust119bin = lowPrio (callPackage ../development/compilers/rust/1.19.0-bin.nix {
+  rust121bin = lowPrio (callPackage ../development/compilers/rust/1.21.0-bin.nix {
      buildRustPackage = callPackage ../build-support/rust {
-       rust = rust119bin;
+       rust = rust121bin;
      };
   });
   rustBeta = lowPrio (recurseIntoAttrs (callPackage ../development/compilers/rust/beta.nix {}));
@@ -14545,8 +14545,8 @@ with pkgs;
       python = python2;
       gnused = gnused_422;
       icu = icu59;
-      cargo = rust119bin.cargo;
-      rustc = rust119bin.rustc;
+      cargo = rust121bin.cargo;
+      rustc = rust121bin.rustc;
     };
   });
 
