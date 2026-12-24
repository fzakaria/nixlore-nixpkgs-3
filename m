From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.lists: avoid O(n^2) tail recursion in compareLists
Date: Thu, 24 Dec 2026 11:51:48 +0000
Message-ID: <606872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606872
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224115148.X0m54NP50ldWALaSHWtu0KCWzB7bkZxGzv2XpwP7duE@z>

- `lib/lists.nix`:
  - `compareLists`: check empty + index 0 + length-1 fast path, then indexed `elemAt` recursion instead of `tail` copying
  - `mutuallyExclusive`: `a == [ ]` instead of `length a == 0`

### Multi-size benchmarks (3-run median, `--no-eval-cache`, Nix 2.35.6)

| Case | Size | Eval CPU | GC Allocated | Thunks |
| --- | --- | ---: | ---: | ---: |
| `compareLists` (equal) | n=1 | 31.5 → 30.3 ms (-3.8%) | 2.72 → 2.63 MiB (-3.3%) | 48,634 → 48,634 (0.0%) |
| `compareLists` (equal) | n=5 | 42.5 → 35.8 ms (-15.9%) | 4.63 → 3.63 MiB (-21.6%) | 104,634 → 92,634 (-11.5%) |
| `compareLists` (equal) | n=20 | 55.1 → 46.6 ms (-15.5%) | 9.97 → 4.17 MiB (-58.1%) | 152,134 → 125,134 (-17.7%) |
| `compareLists` (equal) | n=100 | 49.6 → 39.2 ms (-20.9%) | 24.05 → 3.26 MiB (-86.5%) | 125,884 → 101,384 (-19.5%) |
| `compareLists` (equal) | n=1000 | 41.6 → 19.8 ms (-52.3%) | 64.39 → 1.20 MiB (-98.1%) | 40,642 → 32,658 (-19.6%) |
| `compareLists` (differ at index 0) | n=2..500 | parity | 0.0% delta | 0.0% delta |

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
GitHub: https://github.com/NixOS/nixpkgs/pull/606872
base-commit: b7b8db55ba69cb53af9ae3a2941a0201251e723c
