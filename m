From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] coal: fix out-of-bounds read in octree tobytes
Date: Wed, 30 Dec 2026 08:51:13 +0000
Message-ID: <609341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609341
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230085113.a0wHCjF281mc37xWLKFWBX2juJwItt6M_uQnYVkkjmY@z>

## Summary

Fix an out-of-bounds read in `OcTree::tobytes()` that caused `coal-octree` to crash on Darwin. The code advanced a `CoalScalar *` by `sizeof(CoalScalar) * 3` elements instead of bytes. Reinterpret the pointer as `uint8_t *` before copying the intended byte range, and strengthen the regression test to check the output size and payload.

Upstream issue: https://github.com/coal-library/coal/issues/835

## Things done

- [x] Fits the nixpkgs contribution and packaging guidelines.
- [x] Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-darwin
- [x] Tested, as applicable:
  - [x] `nix-build -A coal` — 33/33 tests passed.
  - [x] `nix-build -A coal --system aarch64-darwin` — 33/33 tests passed, also with `jrl-cmakemodules` 2.5.
  - [x] `nix-build -A python3Packages.coal` — 5/5 tests passed; `coal` and `hppfcl` imports passed.
  - [x] `nix-build -A python3Packages.coal --system aarch64-darwin` — 5/5 tests passed; `coal` and `hppfcl` imports passed.
- [x] `nixfmt --check pkgs/by-name/co/coal/package.nix` and `git diff --check` passed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609341
base-commit: 2dd056a8f31f0e0197f2d7472b9b35ba1abf1a89
