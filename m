From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/22] treewide: install desktop entries (CMake packages)
Date: Sat, 19 Dec 2026 14:19:29 +0000
Message-ID: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose desktop entries for CMake packages. Part of #581798.

Covers:

- `appimageupdate-qt`
- `astromenace`
- `cemu-ti`
- `clipboard-jh`
- `degate`
- `dethrace`
- `doomretro`
- `elmerfem`
- `ezquake`
- `gmic-qt`
- `gnudatalanguage`
- `guglielmo`
- `hasciicam`
- `hyperion-ng`
- `libfive`
- `limesuiteWithGui`
- `lovr`
- `mars`
- `projectm-sdl-cpp`
- `sdr-j-fm`
- `seer`
- `shadps4`

`cask-server` is also in the CMake list of that issue, but nixpkgs does not contain it anymore.

Each package was built. In each output, the desktop entry is present, its icon is present, and its `Exec` program exists. The `Exec` program of `clipboard-jh` is `bash`, as upstream sets it. The entries were not started from a desktop environment.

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
  - [x] [Package tests] at `passthru.tests`.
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

Assisted-by: Claude:claude-fable-5-2

https://claude.ai/code/session_01RbKyH6FbbFtr6XxHWEMBBC

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604678
base-commit: c0eaa6d78da4d8c893ae42ec43aefe50a3aed101
