From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ardia-bin: init at 0.2.51
Date: Mon, 14 Dec 2026 15:49:33 +0000
Message-ID: <602369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602369
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214154933.4r6jAG4vPM-Hy5HJTXpSq-8zRXpcQ21Y9vw0AIGVRsc@z>

New package: [Ardia](https://github.com/ardia-browser/ardia) `0.2.51` for `x86_64-linux`, as a binary repack of upstream's standalone Linux tarball plus the bundled `ardia` CLI tarball. Ported from the verified derivation in repparw/nix#805, with only the package name and update script adapted for nixpkgs.

## Packaging notes

- **Name: `ardia-bin`.** Binary repacks of open-source projects in nixpkgs use the `-bin` suffix to distinguish them from a source build of the same upstream (e.g. `firefox-bin`, `signal-desktop-bin`, `anki-bin`); unsuffixed binary browser packages such as `vivaldi`/`google-chrome` are proprietary with no source-build prospect. Ardia is open source and upstream publishes corresponding source per release, so `ardia` is left free for a future source build. Upstream's Arch package is likewise `ardia-bin`. The installed program remains `ardia` (`meta.mainProgram = "ardia"`, desktop `Exec=ardia %U`).
- **License: `gpl3Only`.** Upstream `NOTICE` states: "Ardia as distributed (the app with its engine, Chromium Framework.framework) is licensed under the GNU General Public License, version 3 (see LICENSE), because its engine is built with Helium's patches, which are GPL-3.0." Ardia's own source files are Apache-2.0, but the distributed binary is the combined GPL-3.0 work, so `gpl3Only` is used for this binary package. Flagging in case reviewers prefer a composite license expression.
- `meta.sourceProvenance = [ lib.sourceTypes.binaryNativeCode ]`, `platforms = [ "x86_64-linux" ]` (upstream `v0.2.51` publishes Linux artifacts for x64 only), maintainer `repparw` (already in `maintainers/maintainer-list.nix`).
- Desktop entry and icon are installed from upstream's files; `installCheckPhase` asserts `Exec=ardia ` in the desktop file.

Critical upstream fixes preserved from the verified derivation:

- `dontStrip = true` — stripping corrupts the CLI's Bun payload in `ardia-core`; every subcommand then fails with `Script not found "<command>"`.
- `autoPatchelfHook` with `autoPatchelfFlags = [ "--preserve-origin" ]` so bundled Chromium libraries beside the main binary stay reachable via `$ORIGIN`; optional Qt5/Qt6 shims are listed in `autoPatchelfIgnoreMissingDeps`.
- Wrapper for `bin/ardia`: `ARDIA_CLI_HOME` points at the store-unpacked CLI in upstream's install layout (`lib/ardia-cli-home/current`), `LD_LIBRARY_PATH` is prefixed with `libglvnd`/`mesa`/`wayland`, and `__EGL_VENDOR_LIBRARY_DIRS` is set to mesa's EGL vendor dir. Without `libEGL.so.1`/`libwayland-egl.so` on the loader path the GPUI host runs but no Wayland window ever maps.
- Upstream dispatch is reproduced: `ardia-launch` delegates to `$ARDIA_CLI_HOME/current/bin/ardia` when an argument names a CLI command, so the single `ardia` entry point handles both browser launches and CLI subcommands. `ardia-cli` is also exposed directly.
- `passthru.updateScript = ./update.sh` updates both the browser tarball hash and the CLI tarball hash (`--source-key=cliSrc`) for the latest GitHub release in one run. Verified locally: on `0.2.51` it reports "up to date", and an `update-source-version --source-key=cliSrc` rewrite with the current version/hash is a no-op, confirming the source key resolves.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. See disclosure below; this PR is opened as draft for maintainer review.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. Scope: `nix-build -A ardia-bin` passes including `installCheckPhase` (`ardia-cli --version` prints `ardia 0.9.0`, `ardia-cli browse --help` offline, desktop `Exec=` check); wrapper contents inspected (`ARDIA_CLI_HOME`, `LD_LIBRARY_PATH`, `__EGL_VENDOR_LIBRARY_DIRS` present). GUI launch was verified live on Wayland/niri with this same derivation in repparw/nix#805 and was not re-run in the headless build environment for this PR.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`. (An `installCheckPhase` is included instead.)
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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

[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

## Verification output (this checkout, x86_64-linux)

- `nix-build -A ardia-bin` — exit 0, including `installCheckPhase`; autoPatchelf warnings only for the 6 ignored optional Qt shims.
- `nix-instantiate --eval` meta check: `ardia-bin-0.2.51`, `GPL-3.0-only`, `mainProgram = "ardia"`, `platforms = [ "x86_64-linux" ]`, `sourceProvenance = binaryNativeCode`, maintainer `repparw`.
- `./result/bin/ardia-cli --version` → `ardia 0.9.0`; `./result/bin/ardia-cli browse --help` exits 0.
- `./pkgs/by-name/ar/ardia-bin/update.sh` → `ardia-bin is up to date: 0.2.51`, exit 0, no file changes.
- `nixfmt --check` and `deadnix` clean; `shellcheck` clean on `update.sh`.

## Open questions for reviewers

1. Per `pkgs/README.md`, security-critical fast-moving browsers need an active committer among the maintainers and explicit Chromium-maintainer approval (cf. discussion on #498572). The maintainer here is `@repparw`; please confirm whether that satisfies the committer requirement. Note this is a binary repack, so Hydra only re-runs the repack/installCheck rather than a full Chromium compile.
2. Is `ardia-bin` the accepted name, or would reviewers prefer `ardia`? Reasoning above; happy to rename.
3. Is a plain `gpl3Only` license acceptable for the distributed binary, or is a composite expression expected given upstream's Apache-2.0 own-source files?
4. The `installCheckPhase` pins the CLI-reported version string (`ardia 0.9.0`), which is versioned independently of the browser version. Intentional canary: a mismatch fails the check and prompts updating the expectation alongside the CLI hash.
5. The store copy cannot carry the setuid `chrome-sandbox` helper, so upstream relies on its user-namespace sandbox check, which passes on NixOS (verified in repparw/nix#805's live launch).

## Disclosure

Per [CONTRIBUTING.md automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): this draft was prepared with LLM assistance (T3 Code/OpenCode, Muse Ember 1.1) at the maintainer's direction, porting the maintainer's own verified derivation from repparw/nix#805. The commit carries an `Assisted-by:` trailer. Opened as a draft so the responsible maintainer can review the text and code before it is marked ready for review.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602369
base-commit: 7f30cf970ce2a21d11ae4172bd06de6922aee6b2
