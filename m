From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] charls: 2.4.5 -> 2.4.6
Date: Sun, 27 Dec 2026 05:12:38 +0000
Message-ID: <607902.c8112602375@nixpkgs.nixlore.dev>
In-Reply-To: <607902@nixpkgs.nixlore.dev>
References: <607902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607902#issuecomment-8112602375
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227051238.i1m8hk2oHS3Ub6Ovlbe4gsfLlXmgW2zCJW4oxA7AZBQ@z>

## :x: `npb` result for [#607902](https://github.com/NixOS/nixpkgs/pull/607902)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52057772475/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 5aacf4da53050724c785923d5369c1c7d1aa536d → 5aacf4da53050724c785923d5369c1c7d1aa536d
* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 5aacf4da53050724c785923d5369c1c7d1aa536d --head 5aacf4da53050724c785923d5369c1c7d1aa536d --patch /dev/stdin <<'PATCH'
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

❌ → ❌ · 2 packages
- `python313Packages.pillow-jpls`
- `python314Packages.pillow-jpls`

🚫 → 🚫 · 3 packages
- `copyparty-full-buggy`
- `copyparty-most`
- `copyparty`

✅ → ✅ · 16 packages
- `charls`
- `orthanc-framework`
- `orthanc-plugin-dicomweb`
- `orthanc.tests.orthanc`
- `orthanc`
- `python313Packages.fabio`
- `python313Packages.hdf5plugin`
- `python313Packages.highdicom`
- `python313Packages.nexusformat`
- `python313Packages.pyjpegls`
- `python314Packages.fabio`
- `python314Packages.hdf5plugin`
- `python314Packages.highdicom`
- `python314Packages.nexusformat`
- `python314Packages.pyjpegls`
- `silx`

---

---
### `x86_64-linux`

❌ → ❌ · 2 packages
- `python313Packages.pillow-jpls`
- `python314Packages.pillow-jpls`

🚫 → 🚫 · 3 packages
- `copyparty-full-buggy`
- `copyparty-most`
- `copyparty`

✅ → ✅ · 16 packages
- `charls`
- `orthanc-framework`
- `orthanc-plugin-dicomweb`
- `orthanc.tests.orthanc`
- `orthanc`
- `python313Packages.fabio`
- `python313Packages.hdf5plugin`
- `python313Packages.highdicom`
- `python313Packages.nexusformat`
- `python313Packages.pyjpegls`
- `python314Packages.fabio`
- `python314Packages.hdf5plugin`
- `python314Packages.highdicom`
- `python314Packages.nexusformat`
- `python314Packages.pyjpegls`
- `silx`
