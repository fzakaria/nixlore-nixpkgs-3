From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jactionlint: 2.7.1 -> 3.0.0; rename to arbitre
Date: Fri, 18 Dec 2026 02:03:34 +0000
Message-ID: <604031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604031
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream renamed `jactionlint` to `arbitre` and rewrote it in Rust for v3.0.0:
https://github.com/jdx/arbitre/releases/tag/v3.0.0

- Move `pkgs/by-name/ja/jactionlint` to `pkgs/by-name/ar/arbitre` and switch to `rustPlatform.buildRustPackage`.
- Add `warnAlias` for `jactionlint` in `pkgs/top-level/aliases.nix`.
- Install shell completions via `installShellFiles`.
- Add `malix` as co-maintainer.

*Disclosure: drafted with LLM assistance (Antigravity), reviewed manually.*

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604031
base-commit: 34fa3d5f9f53a4d2293b8ab756dfb4800c3ddccb
