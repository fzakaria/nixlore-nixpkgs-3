From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.stringsWithDeps: avoid O(n^2) list concat and tail recursion in textClosureList
Date: Thu, 24 Dec 2026 11:51:53 +0000
Message-ID: <606874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606874
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224115153.D7UBaQcmpzRlbuJglHhiLd1-3CrjlAEQnXo0V6Q3Nbk@z>

- `lib/strings-with-deps.nix`:
  - `textClosureList`: `foldl'` with 32-element chunked buffer + single `concatLists` at end; `done // { ${entry} = 1; }` instead of singleton `listToAttrs`

### Multi-size benchmarks (3-run median, `--no-eval-cache`, Nix 2.35.6)

| Case | Size | Eval CPU | GC Allocated | Thunks |
| --- | --- | ---: | ---: | ---: |
| `textClosureList` (chain) | n=1 | 28.3 → 31.3 ms (+10.7%) | 3.26 → 3.78 MiB (+15.8%) | 64,648 → 72,694 (+12.4%) |
| `textClosureList` (chain) | n=5 | 35.5 → 35.2 ms (-1.0%) | 5.34 → 5.53 MiB (+3.7%) | 114,672 → 111,718 (-2.6%) |
| `textClosureList` (chain) | n=20 | 37.7 → 40.9 ms (+8.4%) | 6.35 → 6.46 MiB (+1.7%) | 121,162 → 114,408 (-5.6%) |
| `textClosureList` (chain) | n=100 | 38.9 → 30.3 ms (-22.2%) | 7.79 → 5.94 MiB (-23.7%) | 91,302 → 85,648 (-6.2%) |
| `textClosureList` (chain) | n=500 | 23.6 → 20.3 ms (-14.1%) | 9.26 → 3.75 MiB (-59.5%) | 41,147 → 38,718 (-5.9%) |
| `textClosureList` (flat) | n=5..100 | -13.7% to +16.1% | -9.8% to -62.9% | -13.0% to -19.3% |

### Tests
- `lib/tests/misc.nix`: `[ ]`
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
GitHub: https://github.com/NixOS/nixpkgs/pull/606874
base-commit: b7b8db55ba69cb53af9ae3a2941a0201251e723c
