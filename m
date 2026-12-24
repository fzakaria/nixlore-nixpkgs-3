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
Message-ID: <20261224115146.cPjNKmdP_e6PfFFc7exX-hvoJAJ9_Qkpzz47SUR4TkY@z>

- `lib/attrsets.nix`:
  - `recursiveUpdate` / `recursiveUpdateUntil`: `intersectAttrs` + `mapAttrs` with `shared == { }` fast path
  - `concatMapAttrs`: `mergeAttrsList (attrValues (mapAttrs f v))`
  - `mergeAttrsList`: direct `len == 0..3` fast paths + hoisted `mid` and `count == 2, 3` base cases

### Multi-size benchmarks (3-run median, `--no-eval-cache`, Nix 2.35.6)

| Case | Size | Eval CPU | GC Allocated | Thunks |
| --- | --- | ---: | ---: | ---: |
| `recursiveUpdate` (disjoint) | n=2..1000 | -4.1% to -43.3% | -60.8% to -76.0% | -48.1% to -91.3% |
| `recursiveUpdate` (10% overlap) | n=2..1000 | -9.6% to -46.8% | -30.5% to -58.8% | -51.8% to -79.0% |
| `recursiveUpdate` (100% overlap) | n=2..1000 | -17.7% to -41.2% | -26.4% to -30.9% | -51.6% to -60.0% |
| `recursiveUpdateUntil` (50% overlap) | n=2..1000 | +3.0% to -25.9% | -11.4% to -20.6% | -30.5% to -39.9% |
| `concatMapAttrs` | n=1..1000 | -6.2% to -33.2% | -16.9% to -48.5% | -13.0% to -45.4% |
| `mergeAttrsList` | n=1 | 32.6 → 26.8 ms (-17.9%) | 2.77 → 2.65 MiB (-4.6%) | 30,636 → 30,602 (-0.1%) |
| `mergeAttrsList` | n=2 | 47.7 → 36.4 ms (-23.7%) | 4.96 → 3.59 MiB (-27.7%) | 70,638 → 30,638 (-56.6%) |
| `mergeAttrsList` | n=3 | 45.3 → 32.6 ms (-28.2%) | 5.97 → 3.88 MiB (-35.0%) | 88,640 → 24,640 (-72.2%) |
| `mergeAttrsList` | n=5..1000 | -17.3% to -30.8% | -6.5% to -17.6% | -37.2% to -47.5% |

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
base-commit: b7b8db55ba69cb53af9ae3a2941a0201251e723c
