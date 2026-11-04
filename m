From: "ksio2124" <ksio2124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.ixgbe: init at 6.4.5
Date: Wed, 04 Nov 2026 21:25:11 +0000
Message-ID: <583326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583326
X-GitHub-Login: ksio2124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104212511.tAsvhgjvLze6jIObGfmdv4uUEqCu0n-Fk7B2Hr2O_MI@z>

Add Intel's out-of-tree ixgbe 6.4.5 driver as `linuxPackages.ixgbe`, alongside the existing ixgbevf package. This is the physical-function driver for Intel 10 Gigabit adapters, including X550; it is separate from the virtual-function driver provided by ixgbevf.

The use case is making Intel's vendor driver available for workflows such as nvmupdate64e device-memory access. The package is adapted from a local NixOS derivation used for this purpose. This PR does not change the default in-tree driver or load a module automatically. Opt in with `boot.extraModulePackages = [ config.boot.kernelPackages.ixgbe ];`.

The build handles Nix's split kernel source/build outputs and the upstream Makefile's conflicting `src` variable. Installation uses `modules_install` and `mandocs_install`, leaving depmod and initramfs updates to NixOS, and removes per-package module indexes.

Validation:
- `nix-build -A linuxPackages.ixgbe --no-out-link` succeeded on x86_64-linux against Linux 6.18.60.
- `modinfo` reports ixgbe 6.4.5 and vermagic `6.18.60 SMP preempt mod_unload`.
- Verified that no generated `modules.*` indexes are installed.
- `nixfmt --check` and `git diff --check` passed.
- Attempted `linuxPackages_latest.ixgbe` against Linux 7.3.1: compilation fails because `ixgbe_devlink_minsrev_validate` has an incompatible devlink callback signature. The package marks Linux >= 7.3 broken pending upstream compatibility work.

Notes / open items: runtime validation of this exact package on an X550 and confirmation of compatibility boundaries for other kernel versions have not yet been performed here (no driver was loaded and no firmware was flashed during these checks). Happy to be listed as maintainer for this package if desired.

Source: https://github.com/intel/ethernet-linux-ixgbe/releases/tag/v6.4.5

AI disclosure: OpenAI Codex (GPT-6) assisted with the package, validation, commit message, and initial PR description. The submitter reviewed the package and registration before submission; PR description wording was updated with Antigravity to reflect ready-for-review status.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs, subject to the notes above.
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
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583326
base-commit: 35bdc845d9b332445adbe39a9a5580b449943784
