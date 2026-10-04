From: "Shangshui0302" <Shangshui0302@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] strata: init at 1.2.1
Date: Sun, 04 Oct 2026 10:25:31 +0000
Message-ID: <570118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570118
X-GitHub-Login: Shangshui0302
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004102531.Ki8IM5E3bqrzc57SwciW1kNHVyb_p7LI3scJthVeWD4@z>

Adds [Strata](https://stratafiles.io/), a GTK4 file manager for Linux, built from [v1.2.1](https://github.com/lgse/strata/releases/tag/v1.2.1) with locked Cargo dependencies. The maintainer entry is in a separate commit.

- Ships desktop metadata and FileChooser portal activation pointing at the GTK wrapper; `FileManager1` stays opt-in under `share/strata`.
- Includes `libraw` in preview helpers and `xdg-terminal-exec` on the application wrapper `PATH`.
- Disables RAR/CBR by default (`strata.override { enableRar = true; }` enables it with `unfreeRedistributable`).
- Uses [upstream build switches](https://github.com/lgse/strata/blob/v1.2.1/docs/packaging.md#nix) to keep updates package-managed (`STRATA_UPDATER=disabled`, `STRATA_INTEGRATIONS=package`) and installs the Nix marker.

**Validation (1.2.1):** Built on `x86_64-linux` with sandboxing (3816 tests passed, 0 failed, 18 ignored, 2 filtered; install checks, formatting, eval, `nixpkgs-vet`, and manual check passed). `aarch64-linux` was evaluated locally. RAR-enabled build was not tested.

**Automation disclosure:** Earlier work used Codex (gpt-6.1-sol) and DSH (deepseek-v4.1-flash); the 1.2.1 packaging, verification (including a Python smoke script) and PR text used pi (gpt-6.2-astra). This PR description was later shortened with AI assistance. The contributor tested the candidate and authorized publication.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/570118
base-commit: 243dd8d7ed5a61bb43fdc529d5ae568776935320
