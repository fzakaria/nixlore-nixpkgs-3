From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.modules, lib.options, lib.types: eliminate O(n^2) option and type merges
Date: Thu, 24 Dec 2026 11:51:57 +0000
Message-ID: <606875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606875
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `lib/types.nix`:
  - `types.attrs.merge`: `mergeAttrsList (getValues defs)`
  - `types.attrListWith` (`winningOverridePrio`): `builtins.groupBy` + `mapAttrs` on filtered overrides
  - `types.boolByOr.merge`: `any (def: def.value) defs`
- `lib/options.nix`:
  - `mergeDefaultOption`: `lib.mergeAttrsList list` and `builtins.any (x: x) list`
- `lib/modules.nix`:
  - `mkMergedOptionModule`: recursive `zipAttrsWith` instead of `foldl' recursiveUpdate`
  - `pushDownProperties`: inline `{ _type = "if" / "override"; ... }` construction

### Benchmarks (3-run median, `--no-eval-cache`, Nix 2.35.6)

| Benchmark | Eval CPU | Peak RSS | GC Allocated |
| --- | ---: | ---: | ---: |
| `types.attrs.merge` (2k defs) | 43.8 → 23.7 ms (-45.8%) | 49.5 → 42.2 MiB (-14.8%) | 9.5 → 2.0 MiB (-79.3%) |
| `mergeDefaultOption` (2k defs) | 35.5 → 20.2 ms (-43.1%) | 49.0 → 41.2 MiB (-15.9%) | 8.6 → 1.7 MiB (-80.7%) |
| `types.attrListWith` (2k overrides) | 63.6 → 42.1 ms (-33.8%) | 60.9 → 48.8 MiB (-19.9%) | 19.3 → 7.9 MiB (-59.0%) |
| `mkMergedOptionModule` (600 paths) | 26.8 → 22.8 ms (-14.7%) | 44.2 → 40.9 MiB (-7.4%) | 2.1 → 0.6 MiB (-72.1%) |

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
base-commit: 6ada463490b924b7d9dd622bb63aaa01699f2b4f
