From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vacask: 0.3.4 -> 0.4; openvaf: 24.0.2 -> 24.0.3
Date: Wed, 30 Dec 2026 18:48:21 +0000
Message-ID: <609526.c8231160244@nixpkgs.nixlore.dev>
In-Reply-To: <609526@nixpkgs.nixlore.dev>
References: <609526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609526#issuecomment-8231160244
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#609526](https://github.com/NixOS/nixpkgs/pull/609526)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52813684785/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · afc62e43e1e0d5c33c89284d32995a94268d79fa → afc62e43e1e0d5c33c89284d32995a94268d79fa\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base afc62e43e1e0d5c33c89284d32995a94268d79fa --head afc62e43e1e0d5c33c89284d32995a94268d79fa --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/op/openvaf/package.nix b/pkgs/by-name/op/openvaf/package.nix
index 82801879b97204ff456d3f2433965505f5d99d47..fbce0df2ad468eeb09daaf32180fc99bbe5ca7c1 100644
--- a/pkgs/by-name/op/openvaf/package.nix
+++ b/pkgs/by-name/op/openvaf/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   nix-update-script,
   llvmPackages_22,
+  writableTmpDirAsHomeHook,
 }:
 
 let
@@ -11,17 +12,17 @@ let
 in
 rustPlatform.buildRustPackage.override { inherit (llvmPackages) stdenv; } (finalAttrs: {
   pname = "openvaf";
-  version = "24.0.2";
+  version = "24.0.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "OpenVAF";
     repo = "OpenVAF-Reloaded";
     rev = "v${finalAttrs.version}mob";
-    hash = "sha256-XTfi2hxPLT3tWdudrKOJ5VnvyUTfACirMgItmxJ9yjo=";
+    hash = "sha256-LA2qzz7Vuk1h/beqnvpyiJ4TOG8PQnd4sNbEi/VGTPY=";
   };
 
-  cargoHash = "sha256-+jvaiBCmjd3RrlES+Sc1SskEMOtO1ykOdInMTH/Gazo=";
+  cargoHash = "sha256-YTNeQygrwyyqawvqWUNKeHS4qX2HKoy36spVNSeDe0w=";
 
   nativeBuildInputs = [
     llvmPackages.llvm
@@ -41,6 +42,10 @@ rustPlatform.buildRustPackage.override { inherit (llvmPackages) stdenv; } (final
     "openvaf-driver"
   ];
 
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
   # This is required or else nothing will build
   hardeningDisable = [
     "pic"
diff --git a/pkgs/by-name/va/vacask/package.nix b/pkgs/by-name/va/vacask/package.nix
index 90052de2b282fd177906ad216a5833580b405e11..6038cfbd37f71fbfbd6b3ece976ac8a385c48180 100644
--- a/pkgs/by-name/va/vacask/package.nix
+++ b/pkgs/by-name/va/vacask/package.nix
@@ -14,6 +14,7 @@
 
   # run-time
   boost188,
+  fftw,
   openblasCompat,
   suitesparse,
   tomlplusplus,
@@ -60,7 +61,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vacask";
-  version = "0.3.4";
+  version = "0.4";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -68,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "arpadbuermen";
     repo = "VACASK";
     tag = "_${finalAttrs.version}";
-    hash = "sha256-lJLJr6nk3po2T7zzrFmTI+9iEjSYpSSS8haVO+3QDGE=";
+    hash = "sha256-nYEU6xQX40uCFSFDv3O7WwBts3AV9HZjsVSxFOYRlpw=";
   };
 
   postPatch = ''
@@ -92,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boost188
+    fftw
     openblasCompat
     suitesparse
     tomlplusplus
@@ -111,15 +113,6 @@ stdenv.mkDerivation (finalAttrs: {
     pyEnv
   ];
 
-  disabledTests = [
-    # needs unmerged OpenVAF features (idt fix and OSDI 0.5 absdelay)
-    "test_behavop.sim"
-    "test_delay.sim"
-    "test_delayvar.sim"
-    "test_delayhb.sim"
-    "test_delayhbac.sim"
-  ];
-
   checkFlags = [
     # upstream skips these in CI
     "--label-exclude"
PATCH
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

✅ → ✅ · 2 packages
- `openvaf`
- `vacask`

---

---
### `x86_64-linux`

✅ → ✅ · 2 packages
- `openvaf`
- `vacask`
