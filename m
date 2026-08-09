From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 12:12:09 +0000
Message-ID: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809121209._oJi9fqetXgWrmpONC5TWGqG1vjyYIk7h-_GELB90oI@z>

Some few modules already compiled in cross, by use of `-DQt6...DIR` in `cmakeFlags` to point to various tools needed at build time. This PR extends this to most other modules. It also adds some missing optional dependencies to modules that were reported in the logs.

Exceptions:
* `qtquickeffectmaker`: upstream code explicitly checks for cross builds and forbids it.
* `qtdoc`, `qtwebengine`: haven't been able to fix it, and especially the latter is a hell of a rebuild.
* `qtwebview`: depends on `qtwebengine`

Since we do enable the cross build of many other modules I think this is a reasonable place to end the scope of this PR.

Tested individually via:
```
for m in $(ls -1 pkgs/development/libraries/qt-6/modules/ | sed 's/\.nix$//'); do 
    echo $m
    nix-build -A "qt6Packages.${m}" >/dev/null 2>&1;
    echo $?
done
```
and the `pkgsCross.aarch64-multiplatform` variant of the same loop, with this branch on top of master.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (cross)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550761
base-commit: d4bc2f9dbf2510271c499903f8713db0c09fb3b8
