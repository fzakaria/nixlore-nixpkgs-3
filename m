From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.pytest-forked: fix with pytest 9.2
Date: Mon, 28 Dec 2026 12:38:28 +0000
Message-ID: <608455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608455
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228123828.8_J1UhXgQ__scUnM83q_mmKwqly0mOMyeIwJi_RnRL4@z>


pytest 9.2 changed `TestReport.nodeid` to a property backed by a `NodeId` object. `marshal` cannot serialize it, so every forked test exits with status 3 with pytest-forked 1.7.5. This breaks the packages that use `--forked` in their tests.

- `python3Packages.pytest-forked: fix with pytest 9.2`: adds the fix from the unmerged upstream PR https://github.com/pytest-dev/pytest-forked/pull/112 (commit 011c39af) as a vendored patch.
- `python3Packages.pytest-forked: enable tests`: removes `doCheck = false`. With the patch, the test suite passes (13 passed, 2 xfailed on Python 3.14 and 3.15).

The change rebuilds about 4283 packages, so it targets `staging`. I built `python3Packages.pytest-forked` and `python315Packages.pytest-forked` with their tests on x86_64-linux only. I did not run `nixpkgs-review` on the reverse dependencies.

This PR was prepared with the help of Claude Code (an AI assistant). I reviewed the changes and the test results.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/608455
base-commit: a37d11c7d86fc89193913718932f77b67a045f25
