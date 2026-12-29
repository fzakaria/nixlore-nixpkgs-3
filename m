From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.scancode-toolkit: fix build
Date: Tue, 29 Dec 2026 03:23:04 +0000
Message-ID: <608591.c8172892100@nixpkgs.nixlore.dev>
In-Reply-To: <608591@nixpkgs.nixlore.dev>
References: <608591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608591#issuecomment-8172892100
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229032304.XNnHcBqAQ5PFmSn6ylDruvXS1cGKCmsm2GjT4PTzQyc@z>

## :x: `npb` result for [#608591](https://github.com/NixOS/nixpkgs/pull/608591)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52438806712/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 0f830cd24d11f65a1502a16c798169e62606b015 → 0f830cd24d11f65a1502a16c798169e62606b015\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 0f830cd24d11f65a1502a16c798169e62606b015 --head 0f830cd24d11f65a1502a16c798169e62606b015 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/development/python-modules/extractcode/7z.nix b/pkgs/development/python-modules/extractcode/7z.nix
index e9e92e0564c8ff6427c95da47937386c3668bb4a..d630bfa99b00bf5697a9218f3f1e483da20738e8 100644
--- a/pkgs/development/python-modules/extractcode/7z.nix
+++ b/pkgs/development/python-modules/extractcode/7z.nix
@@ -6,7 +6,7 @@
   p7zip,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "extractcode-7z";
   version = "21.5.31";
   format = "setuptools";
@@ -14,11 +14,16 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "aboutcode-org";
     repo = "scancode-plugins";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-nGgFjp1N1IM/Sm4xLJw5WiZncc369/LqNcwFJBS1EQs=";
   };
 
-  sourceRoot = "${src.name}/builtins/extractcode_7z-linux";
+  sourceRoot = "${finalAttrs.src.name}/builtins/extractcode_7z-linux";
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version='16.5.210531'" "version='${finalAttrs.version}'"
+  '';
 
   propagatedBuildInputs = [ plugincode ];
 
@@ -44,7 +49,7 @@ buildPythonPackage rec {
       asl20
       lgpl21
     ];
-    maintainers = [ ];
+    teams = with lib.teams; [ ngi ];
     platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/development/python-modules/extractcode/libarchive.nix b/pkgs/development/python-modules/extractcode/libarchive.nix
index 1054a42423e92ee5ff9dd0558e3e15801d3e6d06..974ed6007e0c86339918f197ec413958935b246f 100644
--- a/pkgs/development/python-modules/extractcode/libarchive.nix
+++ b/pkgs/development/python-modules/extractcode/libarchive.nix
@@ -13,7 +13,7 @@
   plugincode,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "extractcode-libarchive";
   version = "21.5.31";
   format = "setuptools";
@@ -21,11 +21,16 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "aboutcode-org";
     repo = "scancode-plugins";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-nGgFjp1N1IM/Sm4xLJw5WiZncc369/LqNcwFJBS1EQs=";
   };
 
-  sourceRoot = "${src.name}/builtins/extractcode_libarchive-linux";
+  sourceRoot = "${finalAttrs.src.name}/builtins/extractcode_libarchive-linux";
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version='3.5.1.210531'" "version='${finalAttrs.version}'"
+  '';
 
   preBuild = ''
     pushd src/extractcode_libarchive/lib
@@ -57,7 +62,7 @@ buildPythonPackage rec {
       asl20
       bsd2
     ];
-    maintainers = [ ];
+    teams = with lib.teams; [ ngi ];
     platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/development/python-modules/typecode/libmagic.nix b/pkgs/development/python-modules/typecode/libmagic.nix
index e7869f01b6f6daafa512ea1466d17164cbe6aa70..a82405f3212a423f9364308ad673fefbab76ac5a 100644
--- a/pkgs/development/python-modules/typecode/libmagic.nix
+++ b/pkgs/development/python-modules/typecode/libmagic.nix
@@ -20,6 +20,11 @@ buildPythonPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/builtins/typecode_libmagic-linux";
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version='5.39.210531'" "version='${finalAttrs.version}'"
+  '';
+
   propagatedBuildInputs = [ plugincode ];
 
   preBuild = ''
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

🚫 → 🚫 · 1 package
- `sbom-compliance-tool`

🚫 → ✅ · 7 packages (6 unique)
- `lookup-license` = `python314Packages.lookup-license`
- `python314Packages.extractcode`
- `python314Packages.scancode-toolkit`
- `python314Packages.typecode`
- `python315Packages.extractcode`
- `python315Packages.typecode`

❌ → ✅ · 6 packages
- `python314Packages.extractcode-7z`
- `python314Packages.extractcode-libarchive`
- `python314Packages.typecode-libmagic`
- `python315Packages.extractcode-7z`
- `python315Packages.extractcode-libarchive`
- `python315Packages.typecode-libmagic`

---

---
### `x86_64-linux`

🚫 → 🚫 · 1 package
- `sbom-compliance-tool`

🚫 → ✅ · 7 packages (6 unique)
- `lookup-license` = `python314Packages.lookup-license`
- `python314Packages.extractcode`
- `python314Packages.scancode-toolkit`
- `python314Packages.typecode`
- `python315Packages.extractcode`
- `python315Packages.typecode`

❌ → ✅ · 6 packages
- `python314Packages.extractcode-7z`
- `python314Packages.extractcode-libarchive`
- `python314Packages.typecode-libmagic`
- `python315Packages.extractcode-7z`
- `python315Packages.extractcode-libarchive`
- `python315Packages.typecode-libmagic`
