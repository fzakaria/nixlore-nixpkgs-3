From: "fluffy-den" <fluffy-den@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.{codefind,ovld,jurigged}: init at v0.6.1
Date: Wed, 02 Dec 2026 21:09:46 +0000
Message-ID: <596806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596806
X-GitHub-Login: fluffy-den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202210946.80daUvSmI5-tD33BDkJKvM6vzJlFc6xupv40lSMyVE8@z>

Add `jurigged` 0.6.1 together with its dependencies `codefind` 0.1.7 and `ovld` 0.5.18.

Depends on #596805 (maintainer entry).

## Packages

- `python3Packages.codefind` 0.1.7, https://github.com/breuleux/codefind
- `python3Packages.ovld` 0.5.18, https://github.com/breuleux/ovld
- `python3Packages.jurigged` 0.6.1, https://github.com/breuleux/jurigged (depends on the other two)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [python.section.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (`jurigged --help` prints its usage)
  - [x] Ran `nixpkgs-review` on this PR. (6 packages built, 0 failed)
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## Verification

```console
$ nix-build --no-out-link -E 'with import ./. {}; python3Packages.codefind'
$ nix-build --no-out-link -E 'with import ./. {}; python3Packages.ovld'
$ nix-build --no-out-link -E 'with import ./. {}; python3Packages.jurigged'
...
175 passed, 3 deselected
$ nix-build --no-out-link -E 'with import ./. {}; python313Packages.codefind'
$ nix-build --no-out-link -E 'with import ./. {}; python313Packages.ovld'
$ nix-build --no-out-link -E 'with import ./. {}; python313Packages.jurigged'
...
175 passed, 3 deselected
$ nixpkgs-review rev HEAD -b master --no-shell
6 packages built, 0 failed
```

Test counts: codefind 13 passed, ovld 226 passed with 1 xfailed, jurigged 175 passed with 3 deselected.

## Notes

- The three deselected jurigged tests are `test_prerun`, `test_postrun` and `test_prerun_postrun`. They are flaky in the build sandbox because one rewrite is delivered twice by inotify, and the comment in the expression records that.
- `meta.mainProgram` is set for `jurigged`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/596806
base-commit: a1bcd64d182548dec52583d6cd89410667f49519
