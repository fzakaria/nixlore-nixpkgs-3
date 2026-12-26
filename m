From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.anthropic: fix Darwin tests
Date: Sat, 26 Dec 2026 22:11:30 +0000
Message-ID: <607791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607791
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- allow loopback networking for `python3Packages.anthropic` tests on Darwin
- disable `test_aiohttp_refused_connection_is_not_a_timeout` on Darwin: connecting to a bound but non-listening loopback port times out there instead of failing fast with `ECONNREFUSED`, so the test cannot exercise the intended refused-connection path

#### Test plan

- [x] `NIXPKGS_ALLOW_UNFREE=1 nix-build -A python313Packages.anthropic --no-out-link --show-trace --option sandbox false` on aarch64-darwin — 5882 passed, 27 skipped

Generated with [Devin](https://devin.ai)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607791
base-commit: 79e1a1fa6fc97f61a3957606ce39b8181ed50088
