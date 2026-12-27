From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.oelint-parser: 8.14.0 -> 8.14.1, oelint-adv: 9.16.0 -> 9.16.1
Date: Sun, 27 Dec 2026 09:12:08 +0000
Message-ID: <607970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607970
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update oelint-parser and oelint-adv, and fix their builds on master.

- oelint-parser 8.14.1: https://github.com/priv-kweihmann/oelint-parser/releases/tag/8.14.1
- oelint-adv 9.16.1: https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.16.1

Both releases only add the Python 3.15 classifier. There are no code changes and no new lint rules.

Both packages fail to build on master now:

- `deprecated` 3.0.1 (#591501) does not satisfy oelint-parser's `Deprecated ~= 1.2` in the runtime dependency check. oelint-parser declares the dependency but does not import it, so it is relaxed.
- pytest 9.2 breaks pytest-forked 1.7.5: every forked test exits with status 3, because `TestReport` now has a `NodeId` that `marshal` cannot serialize (pytest-dev/pytest-forked#113). The test suites use `--forked` and share global state between tests, so I apply the open upstream fix (pytest-dev/pytest-forked#112) to the pytest-forked used in `nativeCheckInputs` only. This does not rebuild other packages. Remove the override when pytest-forked has a release with the fix.

oelint-adv 9.16.1 requires `oelint-parser ~= 8.14`, so the version does not depend on 8.14.1. The commits are in one PR because oelint-adv cannot build until the oelint-parser fixes land.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Tested on x86_64-linux only: `oelint-adv --version` prints 9.16.1, `--help` runs, a sample `.bb` file is linted with the expected findings, and `import oelint_parser` reports 8.14.1. The upstream test suites pass (oelint-parser 196, oelint-adv 4858).

AI use: Claude Code (claude-opus-5-5) prepared the changes, ran the checks, and drafted this description. I reviewed the result.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/607970
base-commit: d690dd457dea4c8992895b185aedb2387e6a31ee
