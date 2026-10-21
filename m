From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dashbeam: init at 0.7.2
Date: Wed, 21 Oct 2026 09:43:17 +0000
Message-ID: <576756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576756
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021094317.nU_XfMWWGSuCXfQdmfZp0Z1UH_RoTHNye-LqJGA4Rno@z>

Adds `dashbeam`: P2P file transfer with NAT hole punching on top of iroh, a Tauri 2 desktop
application built from source. Homepage: https://github.com/tonyantony300/dashbeam

Notes on the packaging:

- `cargoHash` instead of `cargoLock.lockFile` from `src`: the latter would make the derivation
  depend on a derivation.
- `buildAndTestSubdir = finalAttrs.cargoRoot`: `cargo-tauri.hook` only points CARGO_TARGET_DIR
  at ./target when this is set, and installs the bundle from there.
- The updater endpoint list is emptied rather than removed: the plugin panics at startup when the
  key is missing, and an empty list leaves it with nothing to download. Updates go through
  `nix-update` (`passthru.updateScript`).
- `beforeBuildCommand` drops `build:wasm`: the wasm bridge only serves the browser build, and
  vite aliases it to a stub otherwise.
- `libappindicator-sys` dlopen()s libayatana-appindicator3.so.1, so no RPATH is generated for it;
  the wrapper puts it on LD_LIBRARY_PATH.
- The bundle names the product DashBeam; `postInstall` renames it to dashbeam so `mainProgram`,
  the desktop entry and the icons agree.

Linux only (`meta.platforms = lib.platforms.linux`): the build needs webkitgtk and the tray
needs libayatana-appindicator.

Disclosure: prepared with CodeBuddy Code 2.171.0 (model auto/hy4-preview); reviewed before
submission. The commit carries the matching `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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

Nothing is ticked that was not done: the binary was exercised at runtime, `nixpkgs-review` built
this on both Linux platforms, and no `passthru.tests` or NixOS test exists for it yet.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/576756
base-commit: 8a36b62ab411643d39a472196d1e2edd642fae5b
