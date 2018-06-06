From: "John Boehr" <john@johnboehr.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackage: preserve output from cargo-vendor
Date: Wed, 06 Jun 2018 01:25:57 +0000
Message-ID: <41519.patch.b510def8e86e@nixpkgs.nixlore.dev>
In-Reply-To: <41519@nixpkgs.nixlore.dev>
References: <41519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41519/commits/b510def8e86ecce8dc356024255c2c3224b74363
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependencies specified as git repos are not working
due to missing output in .cargo/config. This patch
saves the output in fetchcargo and includes parts
of it in the one regenerated in buildRustPackage.
Note that the temporary cargo-config file must
be removed prior to executing cargo update.
---
 pkgs/build-support/rust/default.nix    | 21 +++++++++++++++------
 pkgs/build-support/rust/fetchcargo.nix |  4 +++-
 2 files changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index d7d03aae33ee..218ba647bfbb 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -58,13 +58,21 @@ in stdenv.mkDerivation (args // {
     ${setupVendorDir}
 
     mkdir .cargo
-    cat >.cargo/config <<-EOF
-      [source.crates-io]
-      registry = 'https://github.com/rust-lang/crates.io-index'
-      replace-with = 'vendored-sources'
 
-      [source.vendored-sources]
-      directory = '$(pwd)/$cargoDepsCopy'
+    if [ -f $(pwd)/$cargoDepsCopy/cargo-config ]; then 
+      # removal needed or the checksum fails
+      mv $(pwd)/$cargoDepsCopy/cargo-config .cargo/config
+      sed -i -e '/\[source\.vendored-sources\]/ { N; d; }' .cargo/config
+      sed -i -e '/\[source\.crates-io\]/ { N; d; }' .cargo/config
+    fi
+
+    cat >>.cargo/config <<-EOF
+    [source.crates-io]
+    registry = 'https://github.com/rust-lang/crates.io-index'
+    replace-with = 'vendored-sources'
+
+    [source.vendored-sources]
+    directory = '$(pwd)/$cargoDepsCopy'
     EOF
 
     unset cargoDepsCopy
@@ -97,3 +105,4 @@ in stdenv.mkDerivation (args // {
 
   passthru = { inherit cargoDeps; } // (args.passthru or {});
 })
+
diff --git a/pkgs/build-support/rust/fetchcargo.nix b/pkgs/build-support/rust/fetchcargo.nix
index 42a3ac27cb5b..f322d0825bd5 100644
--- a/pkgs/build-support/rust/fetchcargo.nix
+++ b/pkgs/build-support/rust/fetchcargo.nix
@@ -23,9 +23,10 @@ stdenv.mkDerivation {
 
     ${cargoUpdateHook}
 
-    cargo vendor
+    cargo vendor | tee cargo-config
 
     cp -ar vendor $out
+    cp cargo-config $out
   '';
 
   outputHashAlgo = "sha256";
@@ -35,3 +36,4 @@ stdenv.mkDerivation {
   impureEnvVars = stdenv.lib.fetchers.proxyImpureEnvVars;
   preferLocalBuild = true;
 }
+
