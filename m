From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonshine: 0.22.0 -> 0.24.0
Date: Sun, 27 Dec 2026 12:55:04 +0000
Message-ID: <608034.patch.4d0e2e23832a@nixpkgs.nixlore.dev>
In-Reply-To: <608034@nixpkgs.nixlore.dev>
References: <608034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608034/commits/4d0e2e23832ae93afec8d2738b5683c117bd372b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hgaiser/moonshine/compare/v0.22.0...v0.24.0

Changelog: https://github.com/hgaiser/moonshine/releases/tag/v0.24.0
---
 pkgs/by-name/mo/moonshine/package.nix | 41 ++++++++-------------------
 1 file changed, 12 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
index 0039f1042c95..96e56d50f3c9 100644
--- a/pkgs/by-name/mo/moonshine/package.nix
+++ b/pkgs/by-name/mo/moonshine/package.nix
@@ -7,7 +7,6 @@
   fetchFromGitHub,
   lib,
   libGL,
-  libevdev,
   libgbm,
   libopus,
   libx11,
@@ -15,6 +14,7 @@
   libxres,
   makeBinaryWrapper,
   nix-update-script,
+  pipewire,
   pkg-config,
   rustPlatform,
   shaderc,
@@ -27,31 +27,22 @@
 }:
 
 let
-  # Fetch the C++ sources of inputtino explicitly since the inputtino-sys crate requires them to be present.
-  # Revision matches Cargo.lock
-  inputtino-src = fetchFromGitHub {
-    owner = "games-on-whales";
-    repo = "inputtino";
-    rev = "d28ec79eb63324e68d73a7de22bcb5ff0a6f6bf8";
-    hash = "sha256-xzDsJggQVX5e1twwNvqw5hDXei6OMYA4s5zU4zfp/H0=";
-  };
-
   wsiArch = stdenv.hostPlatform.uname.processor;
 
   ferriscope-wsi = rustPlatform.buildRustPackage (finalAttrs: {
     pname = "ferriscope-wsi";
-    version = "0.5.1";
+    version = "0.6.3";
 
     src = fetchFromGitHub {
       owner = "hgaiser";
       repo = "ferriscope";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-HSxNXoUQab5WBqu3769TQzLAANiIeO9aAwpm/pVxLZM=";
+      hash = "sha256-UpMfWUMQ5qxoBu2SvrbOMdvJLh86coF35XahMy8ea/c=";
     };
 
     __structuredAttrs = true;
 
-    cargoHash = "sha256-HT1T/O4Us3PujUlODJ4pQVrNmds5ODlzYBmZiwo48E0=";
+    cargoHash = "sha256-dUtULcc0JN593N5i4ZY00Y/6fUYbNjq3ECpfJnarTKQ=";
 
     nativeBuildInputs = [
       pkg-config
@@ -96,18 +87,18 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "moonshine";
-  version = "0.22.0";
+  version = "0.24.0";
 
   src = fetchFromGitHub {
     owner = "hgaiser";
     repo = "moonshine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QWPioiMzNW/v6RN7zaVOf9WqH7mLelYOEY9UZZWe2Rw=";
+    hash = "sha256-brJhSDuT1JqQCNMHEH2FNesERLT4VJaXoAVylCdNbSw=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-YE7rC2RwF3POOEtuDiL+cEeB6B29kUZSQ4Vuy5pArvk=";
+  cargoHash = "sha256-uqobp+QzKMKiFDoLeeqBey/OiZP8WHlkBaScWLXlnyQ=";
 
   cargoBuildFlags = [
     "-p"
@@ -115,8 +106,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   checkFlags = [
-    # disk usage is reported differently in the sandbox
-    "--skip=sandbox::profiles::tests::disk_usage_counts_files"
+    # no sysfs in the nix sandbox
+    "--skip=sandbox::devices::tests::finds_the_sysfs_folder_of_a_node"
   ];
 
   nativeBuildInputs = [
@@ -129,28 +120,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     aws-lc
     bash
-    libevdev
     libgbm
     libopus
     libxkbcommon
+    pipewire
     shaderc
     sqlite
   ];
 
   postPatch = ''
-    grep -q 'inputtino#${inputtino-src.rev}' Cargo.lock || {
-      echo "ERROR: inputtino revision needs update (must match Cargo.lock)"
-      exit 1
-    }
-
     grep -q 'hgaiser/ferriscope/${ferriscope-wsi.src.tag}' flake.nix || {
       echo "ERROR: ferriscope-wsi tag needs update (must match flake.nix)"
       exit 1
     }
-
-    substituteInPlace $cargoDepsCopy/*/inputtino-sys-*/build.rs \
-      --replace-fail 'PathBuf::from("../../../")' 'PathBuf::from("${inputtino-src}")' \
-      --replace-fail 'println!("cargo:rustc-link-lib=c++");' ""
   '';
 
   postInstall = ''
@@ -166,6 +148,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # polkit rule for sleep inhibitor
     install -Dm644 dist/50-moonshine-inhibit-sleep.rules \
       "$out/share/polkit-1/rules.d/50-moonshine-inhibit-sleep.rules"
+    install -Dm644 dist/51-moonshine-power.rules \
+      "$out/share/polkit-1/rules.d/51-moonshine-power.rules"
 
     # systemd service
     install -d "$out/lib/systemd/system"
@@ -208,7 +192,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  # NOTE: If upstream bumps inputtino, this must be manually updated above
   passthru = {
     inherit ferriscope-wsi;
     updateScript = _experimental-update-script-combinators.sequence [
