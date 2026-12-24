From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.strings: avoid O(n^2) concat in normalizePath and intermediate attrset in escapeURL
Date: Thu, 24 Dec 2026 11:51:50 +0000
Message-ID: <606873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606873
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `lib/strings.nix`:
  - `normalizePath`: `addContextFrom s (concatStringsSep "/" (filter isString (split "/+" s)))`
  - `escapeURL`: `map ... (attrValues toEscape)` instead of `mapAttrsToList (_: c: ...) toEscape`
  - `toCamelCase`: `parts != [ ]` instead of `length parts > 0`

### Benchmarks (3-run median, `--no-eval-cache`, Nix 2.35.6)

| Benchmark | Eval CPU | Peak RSS | GC Allocated | Thunks |
| --- | ---: | ---: | ---: | ---: |
| `normalizePath` (1k paths) | 98.6 → 26.2 ms (-73.5%) | 65.0 → 40.5 MiB (-37.7%) | 24.2 → 1.6 MiB (-93.2%) | 59,626 → 3,624 (-93.9%) |

### Tests
- `lib/tests/misc.nix`: `[ ]`
- `lib/tests/strings.sh`: `tests ok`
- Verified string context preservation via `builtins.getContext`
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
GitHub: https://github.com/NixOS/nixpkgs/pull/606873
base-commit: 6ada463490b924b7d9dd622bb63aaa01699f2b4f
