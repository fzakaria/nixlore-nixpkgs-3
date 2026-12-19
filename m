From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] playwright: 1.65.2 -> 1.66.1
Date: Sat, 19 Dec 2026 13:41:32 +0000
Message-ID: <604659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604659
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219134132.0TbVnbjQuJ0RyLx9XS_zzFWY6Jlwe36oBgMAduia1Yo@z>

Supersedes #604319.

- `playwright/update.sh`: lock `driver_version` to the commit pinned in `playwright-python`'s `DRIVER_VERSION` and exit early / skip unchanged packages & browsers.
- `playwright`: `1.65.2` -> `1.66.1` ([v1.66.0](https://github.com/microsoft/playwright/releases/tag/v1.66.0), [v1.66.1](https://github.com/microsoft/playwright/releases/tag/v1.66.1))
- `python3Packages.playwright`: `1.65.3` -> `1.66.1` ([v1.66.0](https://github.com/microsoft/playwright-python/releases/tag/v1.66.0), [v1.66.1](https://github.com/microsoft/playwright-python/releases/tag/v1.66.1))
- `playwright-mcp`: `0.0.84` -> `0.0.87` ([v0.0.85](https://github.com/microsoft/playwright-mcp/releases/tag/v0.0.85), [v0.0.86](https://github.com/microsoft/playwright-mcp/releases/tag/v0.0.86), [v0.0.87](https://github.com/microsoft/playwright-mcp/releases/tag/v0.0.87))

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Smoke-tested `playwright-test`, `python3Packages.playwright` (`chromium-headless-shell`, `chromium`, `firefox`, `webkit`), and `playwright-mcp` on `aarch64-darwin`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604659
base-commit: e734e28f08cbd1b3b67811d85a177d3cb1d60146
