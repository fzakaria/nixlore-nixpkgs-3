From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackage: do validateCargoDeps after patchPhase
Date: Tue, 25 Feb 2020 23:14:35 +0000
Message-ID: <81065.patch.8f036e19cb1a@nixpkgs.nixlore.dev>
In-Reply-To: <81065@nixpkgs.nixlore.dev>
References: <81065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81065/commits/8f036e19cb1acb57e93e1d3ddbbefc191fe06f04
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 3fdfc0636f94..3612ff80842a 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -52,12 +52,12 @@ let
   setupVendorDir = if cargoVendorDir == null
     then (''
       unpackFile "$cargoDeps"
-      cargoDepsCopy=$(stripHash $cargoDeps)
+      cargoDepsCopy=$(pwd)/$(stripHash $cargoDeps)
     '' + stdenv.lib.optionalString legacyCargoFetcher ''
       chmod -R +w "$cargoDepsCopy"
     '')
     else ''
-      cargoDepsCopy="$sourceRoot/${cargoVendorDir}"
+      cargoDepsCopy="$(pwd)/$sourceRoot/${cargoVendorDir}"
     '';
 
   rustTarget = if target == null then rust.toRustTarget stdenv.hostPlatform else target;
@@ -93,12 +93,12 @@ stdenv.mkDerivation (filteredArgs // {
     ${setupVendorDir}
 
     mkdir .cargo
-    config="$(pwd)/$cargoDepsCopy/.cargo/config";
+    config="$cargoDepsCopy/.cargo/config";
     if [[ ! -e $config ]]; then
       config=${./fetchcargo-default-config.toml};
     fi;
     substitute $config .cargo/config \
-      --subst-var-by vendor "$(pwd)/$cargoDepsCopy"
+      --subst-var-by vendor "$cargoDepsCopy"
 
     cat >> .cargo/config <<'EOF'
     [target."${rust.toRustTarget stdenv.buildPlatform}"]
@@ -114,8 +114,10 @@ stdenv.mkDerivation (filteredArgs // {
     EOF
 
     export RUST_LOG=${logLevel}
-  '' + stdenv.lib.optionalString validateCargoDeps ''
-    if ! diff source/Cargo.lock $cargoDepsCopy/Cargo.lock ; then
+  ''+ (args.postUnpack or "");
+
+  postPatch = (args.postPatch or "") + stdenv.lib.optionalString validateCargoDeps ''
+    if ! diff Cargo.lock $cargoDepsCopy/Cargo.lock ; then
       echo
       echo "ERROR: cargoSha256 is out of date"
       echo
@@ -131,7 +133,7 @@ stdenv.mkDerivation (filteredArgs // {
     fi
   '' + ''
     unset cargoDepsCopy
-  '' + (args.postUnpack or "");
+  '';
 
   configurePhase = args.configurePhase or ''
     runHook preConfigure
