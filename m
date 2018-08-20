From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackage: optionally use vendor config from cargo-vendor
Date: Mon, 20 Aug 2018 19:13:14 +0000
Message-ID: <45402.patch.fce06a701e21@nixpkgs.nixlore.dev>
In-Reply-To: <45402@nixpkgs.nixlore.dev>
References: <45402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45402/commits/fce06a701e21f718a91aa5bcf76a14a9abf5ace4
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This solves a problem, where the static vendor config in
pkgs/build-support/rust/default.nix would not sufficiently replace all
crates Cargo is looking for.

In the example of #44465, crates located at a git repo would be fetched
by cargo-vendor, but not replaced in the Cargo config. Cargo then tried
to access the network, resulting in build failure.

Suggested-by: @symphorien
---
 pkgs/build-support/rust/default.nix    | 18 ++++++++++++------
 pkgs/build-support/rust/fetchcargo.nix |  6 ++++--
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 820989a76206..2e24443433a1 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -61,14 +61,20 @@ in stdenv.mkDerivation (args // {
     ${setupVendorDir}
 
     mkdir .cargo
-    cat >.cargo/config <<-EOF
-      [source.crates-io]
-      registry = 'https://github.com/rust-lang/crates.io-index'
-      replace-with = 'vendored-sources'
 
-      [source.vendored-sources]
-      directory = '$(pwd)/$cargoDepsCopy'
+    if [ -f "$(pwd)/$cargoDepsCopy/config" ]; then
+      sed "s|directory = \".*\"|directory = \"$(pwd)/$cargoDepsCopy\"|g" \
+        "$(pwd)/$cargoDepsCopy/config" > .cargo/config
+    else
+      cat >.cargo/config <<-EOF
+        [source.crates-io]
+        registry = 'https://github.com/rust-lang/crates.io-index'
+        replace-with = 'vendored-sources'
+
+        [source.vendored-sources]
+        directory = '$(pwd)/$cargoDepsCopy'
     EOF
+    fi
 
     unset cargoDepsCopy
 
diff --git a/pkgs/build-support/rust/fetchcargo.nix b/pkgs/build-support/rust/fetchcargo.nix
index 2670ed528640..94b4ef3e7cc6 100644
--- a/pkgs/build-support/rust/fetchcargo.nix
+++ b/pkgs/build-support/rust/fetchcargo.nix
@@ -23,9 +23,11 @@ stdenv.mkDerivation {
 
     ${cargoUpdateHook}
 
-    cargo vendor
+    mkdir $out
+    cargo vendor > $out/config
+
+    cp -ar vendor/. $out/
 
-    cp -ar vendor $out
   '';
 
   outputHashAlgo = "sha256";
