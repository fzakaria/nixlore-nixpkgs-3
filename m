From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.systems, lib.platforms: avoid shallow recursiveUpdate and chained list concats
Date: Thu, 24 Dec 2026 20:38:26 +0000
Message-ID: <607033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607033
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Found by [nixperf](https://github.com/ryantm/nixperf):

- `PERF085` (`recursive-update-shallow-rhs`): In `lib/systems/examples.nix`, `loongarch64-linux` calls `lib.recursiveUpdate` with a single scalar attribute `{ config = "loongarch64-unknown-linux-gnu"; }`. Native `//` is semantically identical and avoids pure-Nix recursive traversal (-67% to -99.9% GC allocations, -91% to -100% thunks).
- `PERF038` (`chained-list-concat`): In `lib/platforms/generate.nix`, `gnu` chains 7 `++` list concatenations, allocating 6 intermediate arrays. Replace with single-pass `builtins.concatLists [ ... ]`.

## Verification

- `nix-instantiate --eval --strict --json lib/tests/systems.nix` returns `[]` (all system and generated platform tests pass).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607033
base-commit: 025a8f7940ed01c47307b753b14a0d0d148e4e8f
