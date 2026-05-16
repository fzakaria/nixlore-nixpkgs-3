From: "rachyandco" <rachyandco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nym-vpnd, nym-vpnc, nym-vpn-app: init at 2026.18.1; nixos/nym-vpn: init module
Date: Sat, 16 May 2026 14:16:22 +0000
Message-ID: <520938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520938
X-GitHub-Login: rachyandco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260516141622.GuDSy2JKAn5z8A4hPSUAUhSEfEYyFpG1D117Y99TDYA@z>

Initial packaging of `nym-vpn-app`, the Tauri-based desktop GUI client
for the NymVPN mixnet. Communicates with the `nym-vpnd` daemon over
gRPC; the daemon will be packaged in a subsequent PR.

Source: https://github.com/nymtech/nym-vpn-client/tree/nym-vpn-app-v1.29.4

## Notes for reviewers

- This PR also contains a `maintainers: add rachyandco` commit
  (cherry-picked from the closed #519908 at @GraysonTinker's
  request — same pattern used in #519916 for nym-wg-go).
- The whole `nym-vpn-client` monorepo is used as the source tree
  because `nym-vpn-app/src-tauri/Cargo.toml` has path dependencies
  on three crates inside `nym-vpn-core/`. `cargoRoot` points at
  `nym-vpn-app/src-tauri` to keep cargo workspace resolution correct.
- Upstream sets `bundle.active = false`, so we don't use Tauri's
  bundler. The binary is built with plain `cargo build` (via
  `buildRustPackage`) and the desktop entry + icons are installed
  manually in `postInstall`.
- `wrapGAppsHook3` is used with `WEBKIT_DISABLE_DMABUF_RENDERER=1`
  to work around the blank-window-on-Wayland issue with recent
  webkitgtk on nvidia.
- The frontend is built via `npm run build` in `preBuild`. The
  resulting `dist/` is consumed by Tauri's build process which
  inlines it into the binary.
- `cargoLock.outputHashes` covers two git-sourced crates
  (`nym-crypto` and `nym-pemstore`) both pointing at the same
  `nymtech/nym` commit.

Built and smoke-tested on x86_64-linux:
- `nym-vpn-app --help` prints expected CLI usage
- `nym-vpn-app --build-info` reports correct version + Tauri version
- desktop entry installs cleanly with three icon sizes (32, 128, 256)

Disclosure: I work for Nym Technologies; this packaging is offered as
a community contribution.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520938
base-commit: 73b8f559995d5612a113631cb6a305501adac263
