From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust: 1.25.0 -> 1.26.0
Date: Fri, 18 May 2018 17:24:48 +0000
Message-ID: <40732.patch.76f30810718e@nixpkgs.nixlore.dev>
In-Reply-To: <40732@nixpkgs.nixlore.dev>
References: <40732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40732/commits/76f30810718ebc343721a9450385d9ff6c18a19c
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/bootstrap.nix    | 16 ++++++++--------
 pkgs/development/compilers/rust/default.nix      |  6 +++---
 .../compilers/rust/patches/grsec.patch           |  4 ++--
 3 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/compilers/rust/bootstrap.nix b/pkgs/development/compilers/rust/bootstrap.nix
index 44d96bc4ad1d..5079b62d97cf 100644
--- a/pkgs/development/compilers/rust/bootstrap.nix
+++ b/pkgs/development/compilers/rust/bootstrap.nix
@@ -3,16 +3,16 @@
 let
   # Note: the version MUST be one version prior to the version we're
   # building
-  version = "1.24.1";
+  version = "1.25.0";
 
-  # fetch hashes by running `print-hashes.sh 1.24.1`
+  # fetch hashes by running `print-hashes.sh 1.25.0`
   hashes = {
-    i686-unknown-linux-gnu = "a483576bb2ab237aa1ef62b66c0814f934afd8129d7c9748cb9a75da4a678c98";
-    x86_64-unknown-linux-gnu = "4567e7f6e5e0be96e9a5a7f5149b5452828ab6a386099caca7931544f45d5327";
-    armv7-unknown-linux-gnueabihf = "1169ab005b771c4befcdab536347a90242cae544b6b76eccd0f76796b61a534c";
-    aarch64-unknown-linux-gnu = "64bb25a9689b18ddadf025b90d9bdb150b809ebfb74432dc69cc2e46120adbb2";
-    i686-apple-darwin = "c96f7579e2406220895da80a989daaa194751c141e112ebe95761f2ed4ecb662";
-    x86_64-apple-darwin = "9d4aacdb5849977ea619d399903c9378163bd9c76ea11dac5ef6eca27849f501";
+    i686-unknown-linux-gnu = "56c5ffdca29f8a3657d012d24644fd335405d7dac0b720b17f6321111f9c0e55";
+    x86_64-unknown-linux-gnu = "06fb45fb871330a2d1b32a27badfe9085847fe824c189ddc5204acbe27664f5e";
+    armv7-unknown-linux-gnueabihf = "3fc17d77c6d7d2053d0b376974b5d3d07994f71f419fd4eb03bfcb890186d7a5";
+    aarch64-unknown-linux-gnu = "19a43451439e515a216d0a885d14203f9a92502ee958abf86bf7000a7d73d73d";
+    i686-apple-darwin = "bc67b881b8c40f16640cf4e24da7b609feb4e4e1babaa0cce37a2fe33ca63633";
+    x86_64-apple-darwin = "fcd0302b15e857ba4a80873360cf5453275973c64fa82e33bfbed02d88d0ad17";
   };
 
   platform =
diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index f191515b745c..0af430cdba49 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -6,11 +6,11 @@
 
 let
   rustPlatform = recurseIntoAttrs (makeRustPlatform (callPackage ./bootstrap.nix {}));
-  version = "1.25.0";
-  cargoVersion = "0.26.0";
+  version = "1.26.0";
+  cargoVersion = "1.26.0";
   src = fetchurl {
     url = "https://static.rust-lang.org/dist/rustc-${version}-src.tar.gz";
-    sha256 = "0baxjr99311lvwdq0s38bipbnj72pn6fgbk6lcq7j555xq53mxpf";
+    sha256 = "1pc148is2mcan4ladijyfhcj5hxbikrs6dwaw35ivdrkwb29pc2g";
   };
 in rec {
   rustc = callPackage ./rustc.nix {
diff --git a/pkgs/development/compilers/rust/patches/grsec.patch b/pkgs/development/compilers/rust/patches/grsec.patch
index b97b40c24091..87f3e747291c 100644
--- a/pkgs/development/compilers/rust/patches/grsec.patch
+++ b/pkgs/development/compilers/rust/patches/grsec.patch
@@ -1,7 +1,7 @@
 diff --git a/src/test/run-make/relocation-model/Makefile b/src/test/run-make/relocation-model/Makefile
 index b22f34f..c6489bd 100644
---- a/src/test/run-make/relocation-model/Makefile
-+++ b/src/test/run-make/relocation-model/Makefile
+--- a/src/test/run-make-fulldeps/relocation-model/Makefile
++++ b/src/test/run-make-fulldeps/relocation-model/Makefile
 @@ -2,9 +2,11 @@
  
  all: others
