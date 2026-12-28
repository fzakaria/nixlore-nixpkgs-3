From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdf5plugin: fix sperr test
Date: Mon, 28 Dec 2026 16:53:33 +0000
Message-ID: <608550.c8157573850@nixpkgs.nixlore.dev>
In-Reply-To: <608550@nixpkgs.nixlore.dev>
References: <608550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608550#issuecomment-8157573850
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#608550](https://github.com/NixOS/nixpkgs/pull/608550)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52332113949/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 6bf0fe1585bfaa1d0254b81b2a3106e955a949ba → 6bf0fe1585bfaa1d0254b81b2a3106e955a949ba\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 6bf0fe1585bfaa1d0254b81b2a3106e955a949ba --head 6bf0fe1585bfaa1d0254b81b2a3106e955a949ba --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/development/python-modules/hdf5plugin/default.nix b/pkgs/development/python-modules/hdf5plugin/default.nix
index e6129501026710655a661bd00dc7ed94f11f024d..09170821655aa47ae6395bbd109ea4e08b02059a 100644
--- a/pkgs/development/python-modules/hdf5plugin/default.nix
+++ b/pkgs/development/python-modules/hdf5plugin/default.nix
@@ -78,6 +78,12 @@ buildPythonPackage (finalAttrs: {
     # update
     rm -rf src/H5Z-ZFP
     cp --recursive --no-preserve=mode ${h5z-zfp.src} src/H5Z-ZFP
+
+    # TODO remove once https://github.com/silx-kit/hdf5plugin/pull/414 is avaiable in next release
+    substituteInPlace src/hdf5plugin/test.py \
+      --replace-fail \
+        'elif filter_name in ("sz", "zfp"):' \
+        'elif filter_name in ("sperr", "sz", "zfp"):'
   '';
 
   # opt-in to use use system libs instead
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

🚫 → ✅ · 10 packages (8 unique)
- `datalab.tests.full` = `python314Packages.datalab-platform.tests.full`
- `datalab` = `python314Packages.datalab-platform`
- `python314Packages.fabio`
- `python314Packages.nexusformat`
- `python314Packages.sigimax`
- `python315Packages.fabio`
- `python315Packages.nexusformat`
- `silx`

❌ → ✅ · 2 packages
- `python314Packages.hdf5plugin`
- `python315Packages.hdf5plugin`

---

---
### `x86_64-linux`

🚫 → ✅ · 10 packages (8 unique)
- `datalab.tests.full` = `python314Packages.datalab-platform.tests.full`
- `datalab` = `python314Packages.datalab-platform`
- `python314Packages.fabio`
- `python314Packages.nexusformat`
- `python314Packages.sigimax`
- `python315Packages.fabio`
- `python315Packages.nexusformat`
- `silx`

❌ → ✅ · 2 packages
- `python314Packages.hdf5plugin`
- `python315Packages.hdf5plugin`
