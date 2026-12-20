From: "phucisstupid" <phucisstupid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mise: 2026.11.6 -> 2026.12.14
Date: Sun, 20 Dec 2026 18:13:08 +0000
Message-ID: <605148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605148
X-GitHub-Login: phucisstupid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220181308.f9cKWahfh4A_Tlg4gqxPbJf8hBHleDiaJOErXw7qyaA@z>

On macOS arm64, my Home Manager-installed Nix-packaged mise 2026.11.6 fails `mise upgrade` for npm:@opencode/cli and `mise use -g mole` during provenance verification: the Sigstore TUF fetch of [https://tuf-repo-cdn.sigstore.dev/17.root.json](https://tuf-repo-cdn.sigstore.dev/17.root.json) fails with `client error (Connect): bad protocol version`.

- [2026.12.14](https://github.com/jdx/mise/releases/tag/v2026.12.14) · [Changelog](https://github.com/jdx/mise/blob/v2026.12.14/CHANGELOG.md)
- jdx/mise#16409 · jdx/mise#16410 · [scripts/build-tarball.sh](https://github.com/jdx/mise/blob/v2026.12.14/scripts/build-tarball.sh#L76)
- [`tuf_http_client`](https://github.com/jdx/mise/blob/v2026.12.14/crates/mise-sigstore/src/trust.rs#L115) · [`with_tls_backend`](https://github.com/jdx/mise/blob/v2026.12.14/crates/mise-tls/src/lib.rs#L234-L238) · [`reaches_a_server_that_requires_tls_1_3`](https://github.com/jdx/mise/blob/v2026.12.14/crates/mise-tls/src/lib.rs#L521-L540)
- [#597104 (2026.12.2)](https://github.com/NixOS/nixpkgs/pull/597104#issuecomment-7398772128) · [#599762 (2026.12.9)](https://github.com/NixOS/nixpkgs/pull/599762#issuecomment-7839905381)
- [`hash`](https://github.com/qin-guan/nixos/blob/57b077ef1eeafe06febf80010522be559fecbfac/flake.lock) · [`cargoHash`](https://github.com/ethan605/dotfiles/blob/17569cbfd797d829cade4a47a4003bffa56ed60b/private_dot_config/private_nix-darwin/private_modules/private_packages/private_mise.nix)

Assisted-by: OpenAI Codex (GPT-6.3 Astra)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605148
base-commit: 3ae6ee49af98cbf42f2a7a2e3554e6d1fa501936
