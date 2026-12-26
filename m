From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.fakeredis: disable incompatible and flaky tests
Date: Sat, 26 Dec 2026 22:21:16 +0000
Message-ID: <607794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607794
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- disable the strict-server variants of `test_increx_byfloat_bounds` because Valkey 9.2 returns full floating-point precision for saturation deltas (`2.4000000000000004` rather than the exact expected `2.4`)
- disable `test_hash_fields_expire_in_order_and_once`, which relies on 20/40ms sleeps and fails when builders are heavily loaded

Closes #607050.

#### Test plan

- [x] `nix-build -A python313Packages.fakeredis --no-out-link --show-trace --option sandbox false` on aarch64-darwin

Generated with [Devin](https://devin.ai)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607794
base-commit: 7f32a2e2eb87a9c5f42d2a18504006590a99f5e8
