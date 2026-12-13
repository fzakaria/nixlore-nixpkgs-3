From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt6.qtbase: add bashNonInteractive for script shebangs
Date: Sun, 13 Dec 2026 20:35:23 +0000
Message-ID: <602010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602010
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213203523.b6CYq8Xz8-Xf2CqVE2vEfaYWu_cLc2x4Y_a20A-GETI@z>

Adds bashNonInteractive to buildInputs of qt6.qtbase for the shebangs of bin/qt-cmake, bin/qt-cmake-create, bin/qt-configure-module and the other installed shell scripts, because patchShebangs rewrites the shebangs of installed scripts using only host inputs (buildInputs).  python3 is not added, so the Python scripts keep their shebangs and python3 stays out of the closure.  Built on x86_64-linux, aarch64-linux and aarch64-darwin.  Related: #205690.

Build evidence: tree 478c8314389e plus the diffs of this series, each output compared with the cached build of 478c8314389e (files, references, shebangs), in runner-sandbox runs 49025101777 <https://github.com/yzhou216/runner-sandbox/actions/runs/49025101777> and 49093899275 <https://github.com/yzhou216/runner-sandbox/actions/runs/49093899275>.  This branch is on staging 2f96f4c08df8.  Since 478c8314389e, staging changed qtbase (a backported patch dropped); the series hunks apply without conflict.

- x86_64-linux: qt6.qtbase; not built: kdePackages.kate.
- aarch64-linux: qt6.qtbase; not built: kdePackages.kate.
- aarch64-darwin: qt6.qtbase; not available: kdePackages.kate.
- Verdicts: 0 same, 3 intended, 0 ok (rows are attr and system pairs).
- qt6.qtbase: 10 sh and bash shebangs (bin/qt-cmake, bin/qt-cmake-create, bin/qt-configure-module, lib/cmake/Qt6/libexec/qt-internal-ninja.in and qt-internal-strip.in, libexec/qt-cmake-private, qt-cmake-standalone-test, qt-internal-configure-examples, qt-internal-configure-tests, mkspecs/features/uikit/device_destinations.sh) now point at the store bash; no python3 reference.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602010
base-commit: ba9df61e61eb6c305cb3cbb6d421d428e65ae7e8
