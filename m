From: "gdonval" <gdonval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] libsigsegv: add enableSigbusFix option (fix bug related to old kernels)
Date: Thu, 24 Aug 2017 15:00:59 +0000
Message-ID: <28536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28536
X-GitHub-Login: gdonval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

An old (< 3.18.6) kernel bug keeps biting people (#28464, #6028): tests fail because the kernel wrongly emits a SIGBUS upon stack overflow. On systems with old kernels, this makes nix unusable.

Work has already been done to remove `libsigsegv` from `stdenv` bootstrapping process (https://github.com/NixOS/nixpkgs/commit/8137a8cb73833432e8da8281663b56ac01d3ba0b), however it does not solve the problem when `libsigsegv` is still required by a package and the kernel cannot be updated.

###### Things done

- Added a simple patch file: `sigbus_fix.patch`.
- Added a new `enableSigbusFix` attribute defaulting to `false`.
- Added a condition on `enableSigbusFix` to apply the patch.

I couldn't use a full-fledged Nix environment for tests, however the default behaviour (i.e. no patch, no new explicit value) is strictly unchanged.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28536
base-commit: f54018cee869d7018f2d2ff7e1759ee1e74fe2a3
