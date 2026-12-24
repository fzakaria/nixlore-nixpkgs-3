From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.network.internal: use builtins.filter instead of lists.remove in expandIpv6
Date: Thu, 24 Dec 2026 20:37:56 +0000
Message-ID: <607030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607030
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Found by [nixperf](https://github.com/ryantm/nixperf) (`PERF064` / `lib-remove-over-filter`):

- In `lib/network/internal.nix` (`expandIpv6`), replace pure-Nix `lists.remove "" pieces` with native `builtins.filter (x: x != "") pieces`.

## Benchmark (`nixperf profile`, baseline-subtracted)

| Calls (`n`) | GC Alloc Before | GC Alloc After | Delta |
| ---: | ---: | ---: | ---: |
| 50 | 38,080 B | 28,000 B | -26.5% |
| 500 | 180,032 B | 170,160 B | -5.5% |
| 2000 | 629,760 B | 521,584 B | -17.2% |

## Verification

- `bash lib/tests/network.sh` passes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607030
base-commit: 025a8f7940ed01c47307b753b14a0d0d148e4e8f
