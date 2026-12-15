From: "ChanningHe" <ChanningHe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] komodo: add ui
Date: Tue, 15 Dec 2026 11:32:01 +0000
Message-ID: <602735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602735
X-GitHub-Login: ChanningHe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds `komodo.ui` (via `passthru.ui` on `komodo`), packaging the web UI for Komodo Core from the `ui/` and `client/core/ts` directories of the same upstream source/tag.

To use it, set `ui_path` (or `KOMODO_UI_PATH`) to the `komodo.ui` store path—it works directly from the read-only Nix store.

Part of #602018 (`services.komodo-core` will follow in a separate PR).

## Implementation Notes

- **Dependencies:** Uses two `fetchNpmDeps` derivations for the two upstream lockfiles (`npmDeps` for `ui/` and `clientNpmDeps` for `client/core/ts`).
- **Updates:** Configured `updateScript` with `nix-update --subpackage ui --subpackage ui.clientNpmDeps`.
- **Reviewer note:** Since the `komodo` derivation itself is unchanged, `nixpkgs-review` and Hydra will not automatically build this attribute. Please build it explicitly with:
  ```sh
  nix-build -A komodo.ui
  ```
## Verification

- [x] Verified that the build output is byte-identical to `/app/ui` in `ghcr.io/moghtech/komodo-ui:2.4.0` (all 198 files match).
- [x] Built on both `x86_64-linux` and `aarch64-linux` with identical NAR hashes.
- [x] End-to-end smoke test: ran Komodo Core with `komodo.ui` and MongoDB, confirming the login page renders properly in headless Chromium.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602735
base-commit: 0e38b80e89954d74990f056730ca713b6d95cdd6
