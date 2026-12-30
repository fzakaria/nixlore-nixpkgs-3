From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sfcgal: 2.3.0 -> 2.3.1; python3Packages.pysfcgal: 2.3.0 -> 2.3.1
Date: Wed, 30 Dec 2026 17:26:47 +0000
Message-ID: <609502.c8228971373@nixpkgs.nixlore.dev>
In-Reply-To: <609502@nixpkgs.nixlore.dev>
References: <609502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609502#issuecomment-8228971373
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `npb` result for [#609502](https://github.com/NixOS/nixpkgs/pull/609502)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52797772258/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · b03a8651645b2eebd812c48ab72a9effd0db881b → b03a8651645b2eebd812c48ab72a9effd0db881b\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base b03a8651645b2eebd812c48ab72a9effd0db881b --head b03a8651645b2eebd812c48ab72a9effd0db881b --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/sf/sfcgal/package.nix b/pkgs/by-name/sf/sfcgal/package.nix
index d84a2e5d52604cba06b06f7c5d00b3f56fe9ce74..5e3bdec5991a0634c58cd9831dbdbf2997fa0bcc 100644
--- a/pkgs/by-name/sf/sfcgal/package.nix
+++ b/pkgs/by-name/sf/sfcgal/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sfcgal";
-  version = "2.3.0";
+  version = "2.3.1";
 
   src = fetchFromGitLab {
     owner = "sfcgal";
     repo = "SFCGAL";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VwbcAdSORUUbkYoH5H1wkKMOqBlUMltMVYEoNtPH0p4=";
+    hash = "sha256-DNkhoCK7AfLf9vqnKOUE2BCboJFkO232LtaCR414saE=";
   };
 
   buildInputs = [
diff --git a/pkgs/development/python-modules/pysfcgal/default.nix b/pkgs/development/python-modules/pysfcgal/default.nix
index 36220f9755b8aeff1c9e26bc64c158f369f134f8..1a62663055c974f756d29261099696c07eb503f8 100644
--- a/pkgs/development/python-modules/pysfcgal/default.nix
+++ b/pkgs/development/python-modules/pysfcgal/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysfcgal";
-  version = "2.3.0";
+  version = "2.3.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "sfcgal";
     repo = "pysfcgal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-43+AFnXL5fTmLJBlkJrBC87xY5WRYwwwNJgRGfQqB3Y=";
+    hash = "sha256-xop+4D6bz1jXrCYiVHJckWlnsMMRHElAAZFI1a4927Y=";
   };
 
   patches = [
@@ -45,6 +45,12 @@ buildPythonPackage (finalAttrs: {
       url = "https://gitlab.com/sfcgal/pysfcgal/-/commit/faae666b60e1cb03f3533d89d9c30cc8cf92b14a.patch";
       hash = "sha256-tPxVRXAouUbgwLTfZlBp0IaLdJDbzHb+Bu5bS4sJz7I=";
     })
+    # Fix skillion roof and straight skeleton extrusion tests for SFCGAL 2.3.1
+    # https://gitlab.com/sfcgal/pysfcgal/-/merge_requests/269
+    (fetchpatch {
+      url = "https://gitlab.com/sfcgal/pysfcgal/-/commit/070a6f0ecb06b33af46da1668de1ffc62aabbe05.patch";
+      hash = "sha256-rqhL7XqeIYYDmOqq2AyvBeQqjyq6PgDpLVBjd9qxbdI=";
+    })
   ];
 
   buildInputs = [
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
- `python315Packages.pysfcgal`

✅ → ✅ · 2 packages
- `python314Packages.pysfcgal`
- `sfcgal`

---

---
### `x86_64-linux`

🚫 → 🚫 · 1 package
- `python315Packages.pysfcgal`

✅ → ✅ · 2 packages
- `python314Packages.pysfcgal`
- `sfcgal`
