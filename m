From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.meta-types: inline conditionals instead of lib.optionals inside concatMap
Date: Thu, 24 Dec 2026 20:38:49 +0000
Message-ID: <607035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607035
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Found by [nixperf](https://github.com/ryantm/nixperf) (`PERF068` / `optional-helper-in-loop`):

- In `lib/meta-types.nix` (`attrsOf.errors` and `record.errors`), replace curried `lib.optionals (!verify ...) (...)` inside `concatMap` loops with inline `if ... then ... else [ ]` to avoid per-attribute curried thunk allocations.

## Verification

- `nix-instantiate --eval --strict --json lib/tests/misc.nix` returns `[]`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607035
base-commit: 025a8f7940ed01c47307b753b14a0d0d148e4e8f
