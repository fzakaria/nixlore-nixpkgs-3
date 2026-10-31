From: "ilyamiro" <ilyamiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/28] ski: init at 0.7.12
Date: Sat, 31 Oct 2026 20:46:44 +0000
Message-ID: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204644.ByEMeDMDd5bT-BLGmrJ2LcOoc6Uf2nkn_bZcG6gVEAY@z>

Supersedes #581489, which GitHub closed after a broken force-push while updating it to 0.4.1.

Ski is a small, fast, keyboard-friendly file manager written in Rust (egui), which can also serve as the system's xdg-desktop-portal file chooser and as the `org.freedesktop.FileManager1` handler.

Homepage: https://github.com/ilyamiro/Ski

This adds the package and me as its maintainer. Besides the binary, it installs the desktop entry, icon, portal file and D-Bus services. The graphics libraries that winit, glow and wgpu load with dlopen are added to the binary's RPATH, and the programs Ski runs (xdg-utils, p7zip, ffmpeg, …) are put on its PATH by the wrapper. All 207 upstream tests pass in the build.

AI disclosure: the package expression was written with Claude Code (Claude Opus 5.5); I reviewed it, built it on x86_64-linux and tested the resulting binary.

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
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581531
base-commit: fb84b54b7e8c69ed99cdcb68f38228eb171db098
