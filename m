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

- `lib/generators.nix`:
  - `toGitINI` (`gitFlattenAttrs`): balanced binary `recursiveUpdate` instead of lazy `foldl recursiveUpdate`

### Benchmarks (3-run median, `--no-eval-cache`, Nix 2.35.6)

| Benchmark | Eval CPU | Peak RSS | GC Allocated | Thunks |
| --- | ---: | ---: | ---: | ---: |
| `toGitINI` (1.2k nested sections) | 55.9 → 27.5 ms (-50.8%) | 50.9 → 41.5 MiB (-18.5%) | 8.7 → 1.6 MiB (-81.8%) | 78,126 → 20,281 (-74.0%) |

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
base-commit: 6ada463490b924b7d9dd622bb63aaa01699f2b4f
