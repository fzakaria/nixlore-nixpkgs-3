From: "martintrojer" <martintrojer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mdroots: init at 0.4.2
Date: Tue, 29 Dec 2026 10:05:27 +0000
Message-ID: <608867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608867
X-GitHub-Login: martintrojer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229100527.YsJCGkKBosuW1F0LykYY4xMPsZ57_35WlZgcElO2mVI@z>

Adds [mdroots](https://github.com/martintrojer/mdroots) (`0.4.2`), a markdown and org language server and CLI with zero-config root discovery, and includes the `martintrojer` entry in `maintainers/maintainer-list.nix` (same entry as #608843; happy to drop that commit once #608843 merges).

Packaging notes:
- Uses `cargoBuildFlags = [ "--package" "mdroots-cli" "--bin" "mdroots" ]` so only the `mdroots` binary is built and installed (excluding internal workspace tools).
- Links against `sqlite` (`buildInputs = [ sqlite ]`).
- `doCheck = false` because the integration test suite writes large filesystem fixtures and spawns `git`; `versionCheckHook` verifies `mdroots --version`.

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
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/608867
base-commit: a65b900cf5a1d3ad83c773a8abe0cd3093c4628d
