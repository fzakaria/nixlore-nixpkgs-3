From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dashbeam: init at 0.7.4
Date: Wed, 21 Oct 2026 09:43:17 +0000
Message-ID: <576756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576756
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021094317.yYGDqbWY-vCJaMmw7Nmpa_dXdjltyqS8Kd_vl-SnXPo@z>

Adds `dashbeam` and `dashbeam.cli`, both built from the same `v0.7.4` source. `dashbeam` is the
Tauri 2 desktop application and installs `dashbeam-gui`; `dashbeam.cli` packages the `dashbeam-cli`
command and MCP server from the `engine/` Cargo workspace and installs `dashbeam`. The top-level
`dashbeam-cli` attribute aliases `dashbeam.cli`, so the CLI is visible to attribute-based build and
cache traversal without creating a second derivation.

P2P file transfer with NAT hole punching on top of iroh. Homepage:
https://github.com/tonyantony300/dashbeam

Disclosure: prepared with Codex CLI 0.177.4 (model auto/deepseek-v4.1-flash); reviewed by the
responsible person before submission. The commits carry the corresponding `Assisted-by:` trailers.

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

Nothing is ticked that was not done: `dashbeam-gui` was started under Xvfb and `dashbeam --version`
and `--help` were exercised, `nixpkgs-review` built this on both Linux platforms, and no
`passthru.tests` or NixOS test exists for it yet.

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
