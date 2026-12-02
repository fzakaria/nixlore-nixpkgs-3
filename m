From: "flouffy0" <flouffy0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] python3Packages.genesis-world: init at 1.4.7
Date: Wed, 02 Dec 2026 21:10:09 +0000
Message-ID: <596808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596808
X-GitHub-Login: flouffy0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202211009.AUPlNnMnDPovFl5Y213AFL2ty6NQg4uPacJ1FSqc6ck@z>

Add `genesis-world` 1.4.7 together with its dependency chain.

Depends on #596805 (maintainer entry).

## Packages

- `python3Packages.xacro` 2.1.1
- `python3Packages.quadrants` 1.4.0 (manylinux wheel, cp312/cp313/cp314)
- `python3Packages.coacd` 1.0.14 (abi3 manylinux wheel)
- `python3Packages.tetgen` 0.8.4
- `python3Packages.dracopy` 2.2.0
- `python3Packages.pygel3d` 0.8.2
- `python3Packages.libigl` 2.6.3
- `python3Packages.pysplashsurf` 0.14.1.0
- `python3Packages.genesis-world` 1.4.7

Every library in this PR is added together with its in-tree consumer, `genesis-world`, as `pkgs/README.md` asks for new libraries.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [python.section.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (`xacro --help`, `pysplashsurf --help`, `gs.init(backend=gs.cpu)`)
  - [x] Ran `nixpkgs-review` on this PR. (14 packages built, 0 failed; see the note below)
  - [x] [Package tests] at `passthru.tests`. (`genesis-world.passthru.tests.import`, `.init`)
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## Verification

```console
$ nix-build --no-out-link -E 'with import ./. {}; python3Packages.genesis-world'
$ nix-build --check --no-out-link -E 'with import ./. {}; python3Packages.genesis-world'
$ nix-build --no-out-link -E 'with import ./. {}; python3Packages.genesis-world.passthru.tests.import'
$ nix-build --no-out-link -E 'with import ./. {}; python3Packages.genesis-world.passthru.tests.init'
$ nix-build --no-out-link -E 'with import ./. {}; python313Packages.genesis-world'
$ nix-build -E 'with import ./. {}; python3.withPackages (ps: [ ps.genesis-world ])' -o /tmp/genesis-env
$ /tmp/genesis-env/bin/python -c "import genesis as gs; print(gs.__version__)"
1.4.7
$ nixpkgs-review rev HEAD -b master --no-shell
14 packages built, 0 failed
```

Other test counts: xacro 142 passed (2 names deselected because `ament-index-python` is not in nixpkgs), tetgen 30 passed (1 deselected because `pymeshfix` is missing), dracopy 22 passed, pysplashsurf 19 passed (4 CLI tests deselected).

## Notes

- `torch` is listed in `dependencies` although upstream `pyproject.toml` omits it: `genesis/__init__.py` imports it unconditionally, and the README tells users to install PyTorch first.
- The `gs-madrona` pin is deleted in `postPatch`. Its import is guarded, and packaging it would pull in `nvidia-cuda-nvrtc-cu12` and `nvidia-nvjitlink-cu12`, which are proprietary CUDA wheels. (I can't test it because I have an AMD card)
- `dontCheckRuntimeDeps = true` because nixpkgs' `pymeshlab` installs no `.dist-info`, so the runtime dependency hook cannot resolve it. The hook has no per-dependency ignore list.
- `nixpkgs-review` did not detect `genesis-world` and `pysplashsurf` (the only new hyphenated attribute names). Both were built directly on Python 3.13 and 3.14, and `genesis-world` passes `nix-build --check`.
- `pysplashsurf` uses `fetchCargoVendor` rather than `importCargoLock`: the latter reads `${src}/Cargo.lock` at evaluation time, which nixpkgs CI rejects with `allow-import-from-derivation = false`.
- The aarch64 hashes for the quadrants and coacd wheels come from the published PyPI digests; they were not built locally.

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[python.section.md]: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/tree/master/nixos/tests
[lib/tests]: https://github.com/NixOS/nixpkgs/tree/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/tree/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/tree/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596808
base-commit: 28bfa4f6f5cc650bb321fb154e51087968364a31
