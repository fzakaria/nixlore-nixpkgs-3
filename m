From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rustls-ffi: v0.15.7 -> v0.15.8
Date: Sat, 19 Dec 2026 19:18:45 +0000
Message-ID: <604763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604763
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This branch updates the `rustls-ffi` derivation to use [rustls-ffi 0.15.8](https://github.com/rustls/rustls-ffi/releases/tag/v0.15.8). Notably this release updates the underlying `rustls` dep to [0.23.49](https://github.com/rustls/rustls/releases/tag/v%2F0.23.49). That in turn brings improvements in negotiated cryptography, and also deprecates the implicit default cryptography provider machinery, and the `*ring*` cryptography provider. The nixpkgs derivation already uses `aws-lc-rs` instead of `ring` and is unaffected by this change.

The `curl` vTLS backend is using many of the deprecated functions, but the current `curl` derivation builds without `-Werror` and so they are emitted as harmless warnings. These will go away once https://github.com/curl/curl/pull/24575 is merged + released.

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
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [x] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [x] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/604763
base-commit: 223aadb239d01d0a70d4cf973a36c75215a9ddde
