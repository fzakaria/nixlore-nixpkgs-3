From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.loopy: fix compatibility with islpy 2026.2
Date: Tue, 22 Dec 2026 14:23:32 +0000
Message-ID: <605993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605993
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142332.xyXwhEjA4rVutefIwYmMOFxFo16cy_Ox7XngylkX6pA@z>

### Upstream references

- Breaking change in `islpy` 2026.2.1 (https://github.com/inducer/islpy/releases/tag/v2026.2.1):
  > Drop deprecated auto-self-downcasts by @inducer in https://github.com/inducer/islpy/pull/213
- Upstream fix in `loopy` (https://github.com/inducer/loopy/commit/ff5e2e20277c4cc1bbe3f4e8dfb8fe7fac0750a7):
  > `fix: a bunch of isl deprecation for implicit conversions`
- Downstream report (https://github.com/firedrakeproject/firedrake/pull/5378):
  > `islpy` 2026.2 removed the implicit conversion of a `BasicSet` to a `Set`. `loopy` 2025.2 — the newest release, and what `loopy>2024.1` resolves to — calls `BasicSet.make_disjoint()` in `count_insn_runs`

### Reproducer
```sh
nix-shell -p 'python3.withPackages (ps: [ ps.loopy ps.islpy ps.numpy ])' --run 'python3 -c "
import numpy as np, loopy as lp
knl = lp.make_kernel(
    \"{ [i]: 0 <= i < 10 }\",
    \"a[i] = b[i] + c[i]\",
    [lp.GlobalArg(\"a,b,c\", dtype=np.float64, shape=(10,))],
    lang_version=(2018, 2),
)
print(lp.get_op_map(knl, subgroup_size=1))
"'
```
Before (`loopy 2025.2` + `islpy 2026.2.2` on `master`):
```text
  File ".../loopy/statistics.py", line 1454, in count
    set = set.make_disjoint()
          ^^^^^^^^^^^^^^^^^
AttributeError: 'islpy._isl.BasicSet' object has no attribute 'make_disjoint'. Did you mean: 'is_disjoint'?
```
After:
```text
Op(np:dtype('float64'), add, subgroup, "loopy_kernel"): { 10 }
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605993
base-commit: 1c34cc3d4d2b556977fa66c37658044ada102f07
