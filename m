From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sable-desktop: init at 26.12.3
Date: Mon, 12 Oct 2026 07:29:55 +0000
Message-ID: <573087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261012072955.XzC0zAye6zQENFu1PaRQ0_SHp_2yb_FgEcyE6mPn71Y@z>

Desktop client for Sable, a Matrix client. This packages sable-next, which is Sable's stable release since 2.0, as requested in review.

Upstream moved the desktop app from Tauri to Electron in 2.2.3, so this now builds it with Electron like upstream does. The frontend and the vendored crates come from `sable-next-unwrapped`, the Rust core and the audio module are built natively as node modules. Like upstream's stable builds, it takes over the app id and url schemes of Sable 1, so existing Tauri installs are migrated on first start. The cef-binary bump (#571896) isn't needed anymore.

Tested 2.3.8 on x86_64-linux, it's my daily client now: migration from the Tauri 2.2.2 build (both accounts stayed logged in), encrypted messages and history, and a call with noise suppression, retested after rebasing onto current master. Eval checked on aarch64-linux. nixpkgs-review passes on x86_64-linux against current master; since cargoSetupHook now forces system libraries, it links nixpkgs' aws-lc and sqlite.

Based on @bartoostveen's Electron draft and #548099.

This draft includes the commits of #577286 (sable-next-unwrapped) until it's merged.

Parts of this were done with AI assistance (Claude Code), including the testing. I reviewed all of the changes.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573087
base-commit: bb8eeedfa46bed92a58e5a909d8051ceca71bfb9
