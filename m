From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rust: switch to autoPatchelfHook in binaryBuild
Date: Thu, 25 Jul 2019 12:02:32 +0000
Message-ID: <65369.patch.2c3e31e4024d@nixpkgs.nixlore.dev>
In-Reply-To: <65369@nixpkgs.nixlore.dev>
References: <65369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65369/commits/2c3e31e4024d23c7d30d85254f9d945caa9a0449
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- less code
- works also with rust-nightly
---
 .../compilers/rust/binaryBuild.nix            | 37 ++++---------------
 1 file changed, 7 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/compilers/rust/binaryBuild.nix b/pkgs/development/compilers/rust/binaryBuild.nix
index cb2fba96e181..4d8fb154dfaf 100644
--- a/pkgs/development/compilers/rust/binaryBuild.nix
+++ b/pkgs/development/compilers/rust/binaryBuild.nix
@@ -3,21 +3,12 @@
 , src
 , platform
 , versionType
+, autoPatchelfHook
 }:
 
 let
-  inherit (stdenv.lib) optionalString;
   inherit (darwin.apple_sdk.frameworks) Security;
-
-  bootstrapping = versionType == "bootstrap";
-
-  installComponents
-    = "rustc,rust-std-${platform}"
-    + (optionalString bootstrapping ",cargo")
-    ;
-in
-
-rec {
+in rec {
   rustc = stdenv.mkDerivation rec {
     name = "rustc-${versionType}-${version}";
 
@@ -34,25 +25,15 @@ rec {
     buildInputs = [ bash ]
       ++ stdenv.lib.optional stdenv.isDarwin Security;
 
+    nativeBuildInputs = stdenv.lib.optional (!stdenv.isDarwin) autoPatchelfHook;
+
     postPatch = ''
       patchShebangs .
     '';
 
     installPhase = ''
       ./install.sh --prefix=$out \
-        --components=${installComponents}
-
-      ${optionalString (stdenv.isLinux && bootstrapping) ''
-        patchelf \
-          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-          "$out/bin/rustc"
-        patchelf \
-          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-          "$out/bin/rustdoc"
-        patchelf \
-          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-          "$out/bin/cargo"
-      ''}
+        --components=rustc,rust-std-${platform},${stdenv.lib.optionalString (versionType == "bootstrap") ",cargo"}
 
       # Do NOT, I repeat, DO NOT use `wrapProgram` on $out/bin/rustc
       # (or similar) here. It causes strange effects where rustc loads
@@ -78,6 +59,8 @@ rec {
     buildInputs = [ makeWrapper bash ]
       ++ stdenv.lib.optional stdenv.isDarwin Security;
 
+    nativeBuildInputs = stdenv.lib.optional (!stdenv.isDarwin) autoPatchelfHook;
+
     postPatch = ''
       patchShebangs .
     '';
@@ -87,12 +70,6 @@ rec {
       ./install.sh --prefix=$out \
         --components=cargo
 
-      ${optionalString (stdenv.isLinux && bootstrapping) ''
-        patchelf \
-          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-          "$out/bin/cargo"
-      ''}
-
       wrapProgram "$out/bin/cargo" \
         --suffix PATH : "${rustc}/bin"
     '';
