From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.i3ipc: raise test timeout on darwin
Date: Sat, 21 Nov 2026 05:04:45 +0000
Message-ID: <591159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591159
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121050445.JEcicYQ7el8r486MYb6ETymwP5gxJKT2-MTVBD9sqAs@z>

## Problem

The `pytest.ini` gives every test five seconds. This time also includes starting Xvfb and i3, and on Darwin that is sometimes not enough. Then some asynchronous test runs into the timeout, and not always the same one.

So far it has hit:

* `test_event_exceptions`
* `test_get_marks`
* most recently `test_binding_modes` ([build 356904149](https://hydra.nixos.org/build/356904149))

That is why failed and successful builds of the same package alternate on Hydra. The problem could also be reproduced locally.

Disabling individual tests does not solve this reliably. Exactly that can be seen by now: master disabled an affected test in #592085, after which another one failed on the same timeout.

## Change

On Darwin, the test timeout is raised to 30 seconds with `--timeout=30`.

master has disabled five tests by now. This PR re-enables `test/aio/test_event_exceptions.py::TestEventExceptions::test_event_exceptions` of them, because it passes with the longer timeout. The other four stay disabled.

## Tests

Built successfully:

* Python 3.13: ten times
* Python 3.14: ten times

All twenty test runs ended with:
`22 passed, 4 deselected`

## Impact

Dependent packages are, among others:

* `i3a`
* `kitti3`
* `i3-balance-workspace`
* `sway-inactive-windows-transparency`

Examples of failed Hydra builds: [354280892](https://hydra.nixos.org/build/354280892), [356904149](https://hydra.nixos.org/build/356904149).

## AI assistance

Claude Code (Claude Opus 5.5 and Claude Sonnet 5.6) assisted with debugging, analysing the Hydra logs, developing the patch and the test builds. I reviewed and understood the changes myself. The commit contains an `Assisted-by` trailer. I wrote this description in German and had it machine-translated.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
    - only ran for the earlier commit, not again for the current one.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/591159
base-commit: 515ad50cabb3d6ec4a34021bc17bcd71178632e9
