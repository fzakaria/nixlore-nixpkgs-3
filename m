From: "Shangshui0302" <Shangshui0302@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] strata: init at 1.5.0
Date: Sun, 04 Oct 2026 10:25:31 +0000
Message-ID: <570118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570118
X-GitHub-Login: Shangshui0302
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004102531.biL4QQI_q3KMVWffhUiQdmapsnozQmCSn9fV6Kql57U@z>

Adds [Strata](https://stratafiles.io/) [v1.5.0](https://github.com/lgse/strata/releases/tag/v1.5.0) (Rune UI), aligned with upstream's `package.nix`. Maintainer entry is in a separate commit.

- Uses `fetchFromGitHub`, `cargoHash` (no `allowBuiltinFetchGit`), `squashfs-tools`, and `doCheck = false` with no downstream patches.
- Installs bundled plugins (`share/strata/plugins`), `install-source.toml`, desktop metadata, and licenses; exposes `passthru.fileChooserPortal` and `passthru.fileManagerService` (`FileManager1` stays opt-in).
- Keeps `libraw`, `xdg-terminal-exec`, `STRATA_UPDATER=disabled`, `STRATA_INTEGRATIONS=package`, and optional `rarSupport` (`unfreeRedistributable`).

**Validation:** Built and manually launched on `x86_64-linux` (pinned `78cc855faf43`; `strata --version`, `RUNPATH`, `installCheckPhase`, and both `passthru` outputs passed). Rebased onto `8c25f5c756e6` with `nixfmt`, eval (`x86_64-linux`, `aarch64-linux`), and `nixpkgs-vet` passing. `rarSupport = true` and `aarch64-linux` were evaluated only.

**AI:** Antigravity (Gemini Helium (High)), Antigravity (Gemini Neon); earlier: Codex (gpt-6.1-sol), DSH (deepseek-v4.1-flash), pi (gpt-6.2-astra).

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
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570118
base-commit: bfa16c535bd93bec20d41c97927ef1eac8790a43
