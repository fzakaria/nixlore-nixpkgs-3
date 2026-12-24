From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib.modules, lib.options, lib.types: eliminate O(n^2) option and type merges
Date: Thu, 24 Dec 2026 11:51:57 +0000
Message-ID: <606875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606875
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224115157.Unk_MIBIxNcnKYyKFyBaq5O7g5RrD3s_jhJIN4MwO3o@z>

- `lib/types.nix`:
  - `types.attrs.merge`: `foldl'` for `< 128` defs, `mergeAttrsList (getValues defs)` for `>= 128` defs
  - `types.attrListWith` (`winningOverridePrio`): `builtins.groupBy` + `mapAttrs` on filtered overrides
  - `types.boolByOr.merge`: `any (def: def.value) defs`
- `lib/options.nix`:
  - `mergeDefaultOption`: `mergeAttrsList` for `>= 128` attrsets, `builtins.any (x: x) list` for bools
- `lib/modules.nix`:
  - `mkMergedOptionModule`: recursive `zipAttrsWith` instead of `foldl' recursiveUpdate`
  - `pushDownProperties`: inline `{ _type = "if" / "override"; ... }` construction

### Multi-size benchmarks (3-run median, `--no-eval-cache`, Nix 2.35.6)

| Case | Size | Eval CPU | GC Allocated | Thunks |
| --- | --- | ---: | ---: | ---: |
| `types.attrs.merge` | n=1, 2, 5, 20, 100 | parity | 0.0% to +3.0% | 0% (n=1), +1 check/call |
| `types.attrs.merge` | n=1000 | 46.0 → 24.4 ms (-47.0%) | 9.36 → 2.57 MiB (-72.5%) | — |
| `mergeDefaultOption` (attrs) | n=1..100 | parity | 0.0% to +2.9% | 0% (n=1), +1 check/call |
| `mergeDefaultOption` (attrs) | n=1000 | 46.5 → 23.8 ms (-48.9%) | 8.52 → 2.19 MiB (-74.3%) | — |
| `types.boolByOr` (early true) | n=1..500 | -2.6% to -74.3% | -32.8% to -98.0% | -31.1% to -48.4% |
| `types.boolByOr` (all false) | n=1..500 | -7.2% to -29.8% | -32.8% to -63.9% | -14.8% to -48.4% |
| `types.attrListWith` (0 overrides) | n=2..500 | -11.1% to -28.8% (n>=10) | -3.0% to -4.0% | -3.0% to -4.0% |
| `types.attrListWith` (overrides) | n=2..500 | -0.8% to -17.0% | -0.6% to -27.6% | -1.5% to -1.8% |
| `mkMergedOptionModule` | n=1..400 | -2.5% to -25.4% | -1.5% to -76.7% | -1.2% to -40.0% |
| `pushDownProperties` | n=1, 10, 100 | -0.1%, -20.2%, -26.8% | 0.0% | 0.0% |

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
GitHub: https://github.com/NixOS/nixpkgs/pull/606875
base-commit: b7b8db55ba69cb53af9ae3a2941a0201251e723c
