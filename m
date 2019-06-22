From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] rust: work around target/release expectations
Date: Sat, 22 Jun 2019 19:13:54 +0000
Message-ID: <63666.patch.020b06140e22@nixpkgs.nixlore.dev>
In-Reply-To: <63666@nixpkgs.nixlore.dev>
References: <63666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63666/commits/020b06140e229f3e0ad14a490bbbed61419f4b2d
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out-of-tree derivations may rely on copying binaries from target/release
as part of a custom installPhase, so move CARGO_TARGET_DIR and put a
symlink in place just in case.
---
 pkgs/build-support/rust/default.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 95ef928e9e6b..01d97e4fd796 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -44,7 +44,10 @@ let
   cxxForBuild="${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}c++";
   ccForHost="${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
   cxxForHost="${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
-  releaseDir = "target/${stdenv.hostPlatform.config}/${buildType}";
+
+  # sidestep assumptions currently made about "target/release"
+  cargoTargetDir = "target/nix-cargo";
+  releaseDir = "${cargoTargetDir}/${stdenv.hostPlatform.config}/${buildType}";
 
 in stdenv.mkDerivation (args // {
   inherit cargoDeps;
@@ -59,6 +62,8 @@ in stdenv.mkDerivation (args // {
   PKG_CONFIG_ALLOW_CROSS =
     if stdenv.buildPlatform != stdenv.hostPlatform then 1 else 0;
 
+  inherit releaseDir buildType;
+
   postUnpack = ''
     eval "$cargoDepsHook"
 
@@ -80,7 +85,9 @@ in stdenv.mkDerivation (args // {
   configurePhase = args.configurePhase or ''
     runHook preConfigure
     mkdir -p .cargo
-    cat >> .cargo/config <<'EOF'
+    cat >> .cargo/config <<EOF
+    [build]
+    target-dir = "$(pwd)/${cargoTargetDir}"
     [target."${stdenv.buildPlatform.config}"]
     "linker" = "${ccForBuild}"
     ${stdenv.lib.optionalString (stdenv.buildPlatform.config != stdenv.hostPlatform.config) ''
@@ -89,6 +96,13 @@ in stdenv.mkDerivation (args // {
     ''}
     EOF
     cat .cargo/config
+
+    if [[ ! -e target/release ]]; then
+      # for out-of-tree derivations that may have hardcoded "target/release"
+      mkdir -p target
+      ln -sr $releaseDir target/release
+    fi
+
     runHook postConfigure
   '';
 
@@ -120,8 +134,6 @@ in stdenv.mkDerivation (args // {
 
   doCheck = args.doCheck or true;
 
-  inherit releaseDir;
-
   installPhase = args.installPhase or ''
     runHook preInstall
     mkdir -p $out/bin $out/lib
