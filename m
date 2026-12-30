From: "thomasgho" <thomasgho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] meshlab: use upstream desktop file
Date: Wed, 30 Dec 2026 02:14:09 +0000
Message-ID: <609243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609243
X-GitHub-Login: thomasgho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Remove nixpkgs' outdated `meshlab.desktop` and its `postPatch` installation in favor of MeshLab 2025.07's upstream desktop entry.

- **Cause:** nixpkgs' copy (added in `f1e4b3aefb`, #83302) sets `Icon=@out@/share/icons/hicolor/meshlab.png`, which no longer exists after upstream moved the icon (`icons/pixmaps` in 2020.07, then `hicolor/512x512/apps` in 2021.10).
- **Upstream replacement:** MeshLab 2025.07 ships `resources/linux/meshlab.desktop` (`Icon=meshlab`, `PrefersNonDefaultGPU=true`) and installs it via `src/CMakeLists.txt` (~line 273).
- **Scope:** Linux only (macOS was unaffected).

## Rebuild impact

- `meshlab`
- `python3Packages.pymeshlab`



 ## Things done

  - [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
  - [x] Follows the [automation/AI policy].
  - Built on platform:
    - [x] x86_64-linux
    - [ ] aarch64-linux
    - [ ] aarch64-darwin
  - Tested, as applicable:
    - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/609243
base-commit: 346e6840052161974503644dc9ba0fd027a904ad
