From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.scancode-toolkit: fix build
Date: Mon, 28 Dec 2026 18:03:48 +0000
Message-ID: <608591.c8159493804@nixpkgs.nixlore.dev>
In-Reply-To: <608591@nixpkgs.nixlore.dev>
References: <608591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608591#issuecomment-8159493804
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228180348.QBUAHmP6v7u1jAoNxcgXFupGrBosJO4u1kE0d-BAKtI@z>

## :x: `npb` result for [#608591](https://github.com/NixOS/nixpkgs/pull/608591)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52348939880/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 4ed08cd7a6a6aebfe9306256b23ed97cf1e8a563 → 4ed08cd7a6a6aebfe9306256b23ed97cf1e8a563\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 4ed08cd7a6a6aebfe9306256b23ed97cf1e8a563 --head 4ed08cd7a6a6aebfe9306256b23ed97cf1e8a563 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/development/python-modules/extractcode/7z.nix b/pkgs/development/python-modules/extractcode/7z.nix
index e9e92e0564c8ff6427c95da47937386c3668bb4a..ff84b0fe48eb10d17311d13c19234bf3edc27206 100644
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
+      --replace-fail "version='5.39.210531'" "version='${finalAttrs.version}'"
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

❌ → ❌ · 2 packages
- `python314Packages.extractcode-7z`
- `python315Packages.extractcode-7z`

🚫 → 🚫 · 6 packages (5 unique)
- `lookup-license` = `python314Packages.lookup-license`
- `python314Packages.extractcode`
- `python314Packages.scancode-toolkit`
- `python315Packages.extractcode`
- `sbom-compliance-tool`

🚫 → ✅ · 2 packages
- `python314Packages.typecode`
- `python315Packages.typecode`

❌ → ✅ · 2 packages
- `python314Packages.typecode-libmagic`
- `python315Packages.typecode-libmagic`

---

---
### `x86_64-linux`

❌ → ❌ · 2 packages
- `python314Packages.extractcode-7z`
- `python315Packages.extractcode-7z`

🚫 → 🚫 · 6 packages (5 unique)
- `lookup-license` = `python314Packages.lookup-license`
- `python314Packages.extractcode`
- `python314Packages.scancode-toolkit`
- `python315Packages.extractcode`
- `sbom-compliance-tool`

🚫 → ✅ · 2 packages
- `python314Packages.typecode`
- `python315Packages.typecode`

❌ → ✅ · 2 packages
- `python314Packages.typecode-libmagic`
- `python315Packages.typecode-libmagic`
