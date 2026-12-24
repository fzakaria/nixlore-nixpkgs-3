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

- `lib/strings-with-deps.nix`:
  - `textClosureList`: `foldl'` cons-list accumulation + `genericClosure` / `genList` materialization; `done // { ${entry} = 1; }` instead of singleton `listToAttrs`

### Benchmarks (3-run median, `--no-eval-cache`, Nix 2.35.6)

| Benchmark | Eval CPU | Peak RSS | GC Allocated | List `++` Concats |
| --- | ---: | ---: | ---: | ---: |
| `textClosureList` (1.5k chain, `deepSeq`) | 25.8 → 21.3 ms (-17.4%) | 55.6 → 44.5 MiB (-20.1%) | 12.5 → 4.2 MiB (-66.5%) | 4,500 → 0 (-100.0%) |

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
base-commit: 6ada463490b924b7d9dd622bb63aaa01699f2b4f
