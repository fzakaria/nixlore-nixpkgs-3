From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] charls: 2.4.5 -> 2.4.6
Date: Sun, 27 Dec 2026 06:00:46 +0000
Message-ID: <607903.c8113389375@nixpkgs.nixlore.dev>
In-Reply-To: <607903@nixpkgs.nixlore.dev>
References: <607903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607903#issuecomment-8113389375
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#607903](https://github.com/NixOS/nixpkgs/pull/607903)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52057759671/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 2345f3baa694d0ce6d1c24129875d107449b1a9f → 2345f3baa694d0ce6d1c24129875d107449b1a9f\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 2345f3baa694d0ce6d1c24129875d107449b1a9f --head 2345f3baa694d0ce6d1c24129875d107449b1a9f --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/ch/charls/package.nix b/pkgs/by-name/ch/charls/package.nix
index 4ee6127bbc6bea6810df4132ec62ccf443bf1c31..21c5270881a2fba4ac9ba6437288936eb656fde0 100644
--- a/pkgs/by-name/ch/charls/package.nix
+++ b/pkgs/by-name/ch/charls/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "charls";
-  version = "2.4.5";
+  version = "2.4.6";
 
   src = fetchFromGitHub {
     owner = "team-charls";
     repo = "charls";
     tag = finalAttrs.version;
-    hash = "sha256-uVXgmVdGXmE3jEkRmNdaD+xjD/vY82QbmfhQ+YJDQtk=";
+    hash = "sha256-et45rRJZgwVehw5+tn/cULvT7hHaM6n8fA5e7OJSiic=";
   };
 
   postPatch = ''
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

✅ → ✅ · 26 packages (25 unique)
- `charls`
- `datalab.tests.full` = `python314Packages.datalab-platform.tests.full`
- `datalab`
- `orthanc-framework`
- `orthanc-plugin-dicomweb`
- `orthanc.tests.orthanc`
- `orthanc`
- `python313Packages.datalab-platform.tests.full`
- `python313Packages.datalab-platform`
- `python313Packages.fabio`
- `python313Packages.hdf5plugin`
- `python313Packages.highdicom`
- `python313Packages.nexusformat`
- `python313Packages.pillow-jpls`
- `python313Packages.pyjpegls`
- `python313Packages.sigimax`
- `python314Packages.datalab-platform`
- `python314Packages.fabio`
- `python314Packages.hdf5plugin`
- `python314Packages.highdicom`
- `python314Packages.nexusformat`
- `python314Packages.pillow-jpls`
- `python314Packages.pyjpegls`
- `python314Packages.sigimax`
- `silx`

---

---
### `x86_64-linux`

✅ → ✅ · 26 packages (25 unique)
- `charls`
- `datalab.tests.full` = `python314Packages.datalab-platform.tests.full`
- `datalab`
- `orthanc-framework`
- `orthanc-plugin-dicomweb`
- `orthanc.tests.orthanc`
- `orthanc`
- `python313Packages.datalab-platform.tests.full`
- `python313Packages.datalab-platform`
- `python313Packages.fabio`
- `python313Packages.hdf5plugin`
- `python313Packages.highdicom`
- `python313Packages.nexusformat`
- `python313Packages.pillow-jpls`
- `python313Packages.pyjpegls`
- `python313Packages.sigimax`
- `python314Packages.datalab-platform`
- `python314Packages.fabio`
- `python314Packages.hdf5plugin`
- `python314Packages.highdicom`
- `python314Packages.nexusformat`
- `python314Packages.pillow-jpls`
- `python314Packages.pyjpegls`
- `python314Packages.sigimax`
- `silx`
