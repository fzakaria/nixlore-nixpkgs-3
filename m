From: "Keyruu" <Keyruu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mcp-proxy: 0.13.0 -> 0.13.3
Date: Tue, 08 Dec 2026 15:03:11 +0000
Message-ID: <599374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599374
X-GitHub-Login: Keyruu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208150311.pDxHgNl49gDxgjh9weFvAnyg2iI4QYkInsgfwirnKxQ@z>

Update mcp-proxy to 0.13.3 as there has been a needed security fix. Fixes #599354.

0.13.3 requires `mcp>=1.30.0`, which is already on master via `python3Packages.mcp_1: 1.29.0 -> 1.30.0` (20240334386d). Backporting to release-26.11 needs that commit as well, since `mcp_1` is still at 1.29.0 there.

The bump to 0.15.x will follow in a separate, master-only PR so that this one stays backportable.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (`mcp-proxy` tested over SSE and streamable HTTP. `mcp-reverse-proxy` fails to import on 0.13.0 and 0.13.3, which is an upstream bug.)
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

AI disclosure: prepared with AI assistance (`Assisted-by: Pi (deepseek-v4.1-flash)` and `Assisted-by: Claude Code (claude-opus-5-5)` in the commit), reviewed by the package maintainer before marking ready.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599374
base-commit: aaeb0082723400fe86753c43f30bd26b4cbde9a2
