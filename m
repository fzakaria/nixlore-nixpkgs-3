From: "Sha1rholder" <Sha1rholder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] deepseek-harness-desktop: init at 0.4.0-rc.1
Date: Mon, 28 Dec 2026 20:30:10 +0000
Message-ID: <608649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608649
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228203010.290mFQukMQya0LxtfFymvnA_VNvf5LW-Wd6j0jzcUYk@z>

Added package `deepseek-harness-desktop`

https://www.deepseek.com/harness/

DSH Desktop is open-source, but I'm not building it from source because the commit recorded in the official AppImage doesn't exist in the public GitHub repo.

---

[Persistent terminal (deepseek-ai/deepseek-harness#1913)](https://github.com/deepseek-ai/deepseek-harness/discussions/1913): The package replaces the hard-coded `/bin/bash` path in the persistent terminal with Bash from the Nix store.

[Default workspace on minimal Linux installations (deepseek-ai/deepseek-harness#16218)](https://github.com/deepseek-ai/deepseek-harness/discussions/16218): The package supplies `xdg-user-dir` and falls back to `~/Documents` only when `user-dirs.dirs` is absent.

Bundled `libvips-cpp.so*` in `sharp`: The package restores the untouched `libvips-cpp.so*` after `autoPatchelf` in `postFixup`, as `patchelf` corrupts its ELF layout and causes segfaults on `dlopen`.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608649
base-commit: 052f55cc447af82e8202046c28a5d0e3c9025fe6
