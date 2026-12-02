From: "fluffy-den" <fluffy-den@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.{grimp,import-linter}: init at v2.17
Date: Wed, 02 Dec 2026 21:10:31 +0000
Message-ID: <596810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596810
X-GitHub-Login: fluffy-den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202211031.ZypGVO8vuRPOrTPAIp00TXOiFS1VEb9Ugzv8rIZK7vY@z>

Add `import-linter` 2.17 together with its dependency `grimp` 3.20.

Depends on #596805 (maintainer entry).

This supersedes #455958 (grimp 3.12 and import-linter 2.5.2), which is stale and has merge conflicts.

## Packages

- `python3Packages.grimp` 3.20, https://github.com/python-grimp/grimp
- `python3Packages.import-linter` 2.17, https://github.com/import-linter/import-linter (depends on grimp)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [python.section.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (`lint-imports --help` and `import-linter --help`)
  - [x] Ran `nixpkgs-review` on this PR. (4 packages built, 0 failed)
  - [x] [Package tests] at `passthru.tests`. (`grimp.passthru.tests.build-graph`)
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## Verification

```console
$ nix-build --no-out-link -E 'with import ./. {}; python3Packages.grimp'
$ nix-build --no-out-link -E 'with import ./. {}; python3Packages.import-linter'
...
653 passed
$ nix-build --no-out-link -E 'with import ./. {}; python313Packages.grimp'
$ nix-build --no-out-link -E 'with import ./. {}; python313Packages.import-linter'
...
653 passed
$ nix-build --no-out-link -E 'with import ./. {}; python3Packages.grimp.passthru.tests.build-graph'
$ cat $(nix-build --no-out-link -E 'with import ./. {}; python3Packages.grimp.passthru.tests.build-graph')
23
$ nixpkgs-review rev HEAD -b master --no-shell
4 packages built, 0 failed
```

## Notes

- grimp is built from the PyPI sdist because the GitHub repository has no `Cargo.lock`; the sdist bundles `rust/Cargo.lock`, which makes `cargoDeps` reproducible. `cargoRoot = "rust"` is set, and maturin discovers the crate.
- `grimp` sets `doCheck = false` because the sdist ships only Rust tests, not a Python suite. `passthru.tests.build-graph` builds a real import graph through the compiled `_rustgrimp` extension.
- import-linter's UI tests are deselected: they need the optional `[ui]` dependencies (`fastapi`, `uvicorn`, `httpx`) and they spawn the `import-linter` console script, which does not exist during `checkPhase`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/596810
base-commit: a1bcd64d182548dec52583d6cd89410667f49519
