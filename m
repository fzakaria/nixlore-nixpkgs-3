From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.attrsets: optimize recursiveUpdate, concatMapAttrs, mergeAttrsList
Date: Thu, 24 Dec 2026 11:51:46 +0000
Message-ID: <606871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606871
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `lib/attrsets.nix`:
  - `recursiveUpdate` / `recursiveUpdateUntil`: `intersectAttrs` + `mapAttrs` with `shared == { }` fast path
  - `concatMapAttrs`: `mergeAttrsList (attrValues (mapAttrs f v))`
  - `mergeAttrsList`: hoist `mid` and inline 2/3-element base cases

### Benchmarks (3-run median, `--no-eval-cache`, Nix 2.35.6)

| Benchmark | Eval CPU | Peak RSS | GC Allocated | Thunks |
| --- | ---: | ---: | ---: | ---: |
| `recursiveUpdate` (5k keys, 10% overlap) | 34.4 → 31.1 ms (-9.8%) | 47.7 → 46.3 MiB (-3.0%) | 5.6 → 4.5 MiB (-18.5%) | 71,124 → 58,090 (-18.3%) |
| `recursiveUpdateUntil` (5k keys) | 39.8 → 30.9 ms (-22.3%) | 47.4 → 46.4 MiB (-2.1%) | 5.5 → 4.7 MiB (-14.5%) | 72,590 → 61,590 (-15.2%) |
| `concatMapAttrs` (8k keys) | 41.1 → 35.6 ms (-13.5%) | 48.0 → 47.6 MiB (-0.8%) | 7.2 → 6.9 MiB (-4.4%) | 40,627 → 36,332 (-10.6%) |
| `mergeAttrsList` (10k sets) | 42.3 → 42.6 ms (+0.9%) | 50.1 → 50.3 MiB (+0.5%) | 8.8 → 8.4 MiB (-5.3%) | 60,616 → 42,905 (-29.2%) |

### Tests
- `lib/tests/misc.nix`: `[ ]`
- `lib/tests/modules.sh`: 415 Pass, 0 Fail
## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy] (draft created with Antigravity (Gemini) + `nixperf`; pending human review before marking ready).
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606871
base-commit: 6ada463490b924b7d9dd622bb63aaa01699f2b4f
