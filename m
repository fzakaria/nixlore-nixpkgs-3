From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.generators: use balanced recursiveUpdate in toGitINI
Date: Thu, 24 Dec 2026 11:52:00 +0000
Message-ID: <606876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606876
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224115200.mbC5mreTiuY-o5jtBk7T0SlBHqHSMSqR40O3jfAt8F8@z>

- `lib/generators.nix`:
  - `toGitINI` (`gitFlattenAttrs`): fast-return `attrs` when `namesToRewrite == [ ]`; balanced binary `recursiveUpdate` instead of lazy `foldl recursiveUpdate`

### Multi-size benchmarks (3-run median, `--no-eval-cache`, Nix 2.35.6)

| Case | Size | Eval CPU | GC Allocated | Thunks |
| --- | --- | ---: | ---: | ---: |
| `toGitINI` (flat) | n=1..100 | -7.2% to -17.8% (n<=20) | -1.0% to -14.5% | -0.3% to -20.9% |
| `toGitINI` (nested) | n=1, 5, 20 | parity | 0.0% to -0.4% | 0.0% to -2.5% |
| `toGitINI` (nested) | n=100 | 34.8 → 35.2 ms (+1.1%) | 3.47 → 2.56 MiB (-26.3%) | 35,450 → 30,650 (-13.5%) |
| `toGitINI` (nested) | n=400 | 39.2 → 25.2 ms (-35.7%) | 3.94 → 1.78 MiB (-55.0%) | 37,049 → 20,285 (-45.2%) |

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
GitHub: https://github.com/NixOS/nixpkgs/pull/606876
base-commit: b7b8db55ba69cb53af9ae3a2941a0201251e723c
