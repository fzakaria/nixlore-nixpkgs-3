From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rust-nightly-bin: init at 2019-07-24
Date: Thu, 25 Jul 2019 12:02:33 +0000
Message-ID: <65369.patch.bfe31345faff@nixpkgs.nixlore.dev>
In-Reply-To: <65369@nixpkgs.nixlore.dev>
References: <65369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65369/commits/bfe31345faff27273ad7375bde1db8c3606b0da4
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now required for rust-racer to build.
---
 .../compilers/rust/nightly-bin.nix            | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/compilers/rust/nightly-bin.nix

diff --git a/pkgs/development/compilers/rust/nightly-bin.nix b/pkgs/development/compilers/rust/nightly-bin.nix
new file mode 100644
index 000000000000..3cf99c1decdc
--- /dev/null
+++ b/pkgs/development/compilers/rust/nightly-bin.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchurl, callPackage }:
+
+let
+  # Note: the version MUST be one version prior to the version we're
+  # building
+  version = "2019-07-24";
+
+  # fetch hashes by running `print-hashes.sh nightly 2019-07-24`
+  hashes = {
+    i686-unknown-linux-gnu = "0c6f1fc6c44fbd1edae89fcc448d8fb39cffb3b162c8eac958cf3de503eecd37";
+    x86_64-unknown-linux-gnu = "0cb9d47bd1bd8fa2df8879b2658ef11a7bf825cee4c23325c07a2de7698cde3b";
+    armv7-unknown-linux-gnueabihf = "7960aae6ec8d9c5732cef90a2dbb1cda6458f7bd1e4be99371e426927634e50f";
+    aarch64-unknown-linux-gnu = "c6c7dbe881d0c24b640cd722b7ec8ac5121659606c5d0a1664748bda32eccca2";
+    i686-apple-darwin = "755661052712dabcf319046255958810be3caeefe9a879ebab030d691a9d627d";
+    x86_64-apple-darwin = "a9ab691252ce957c572a7203b549315c07989b2c13b9aefa3143671f766625d8";
+  };
+
+  platform =
+    if stdenv.hostPlatform.system == "i686-linux"
+    then "i686-unknown-linux-gnu"
+    else if stdenv.hostPlatform.system == "x86_64-linux"
+    then "x86_64-unknown-linux-gnu"
+    else if stdenv.hostPlatform.system == "armv7l-linux"
+    then "armv7-unknown-linux-gnueabihf"
+    else if stdenv.hostPlatform.system == "aarch64-linux"
+    then "aarch64-unknown-linux-gnu"
+    else if stdenv.hostPlatform.system == "i686-darwin"
+    then "i686-apple-darwin"
+    else if stdenv.hostPlatform.system == "x86_64-darwin"
+    then "x86_64-apple-darwin"
+    else throw "missing bootstrap url for platform ${stdenv.hostPlatform.system}";
+
+  src = fetchurl {
+    url = "https://static.rust-lang.org/dist/${version}/rust-nightly-${platform}.tar.gz";
+    sha256 = hashes."${platform}";
+  };
+
+in callPackage ./binaryBuild.nix
+  { inherit version src platform;
+    versionType = "nightly";
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ab18580706d..03e4378a5c1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8093,6 +8093,9 @@ in
   rust = callPackage ../development/compilers/rust {
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
   };
+  rust-nightly-bin = callPackage ../development/compilers/rust/nightly-bin.nix {};
+  rustNightlyPlatform = pkgs.recurseIntoAttrs (pkgs.makeRustPlatform rust-nightly-bin);
+
   rustPackages = rust.packages.stable;
   inherit (rustPackages) cargo rustc rustPlatform;
   inherit (rust) makeRustPlatform;
