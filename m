From: "ilovelinux" <ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.datamodel-code-generator: 0.71.0 -> 0.115.0
Date: Mon, 28 Sep 2026 12:22:20 +0000
Message-ID: <567856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567856
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260928122220.Q2BIr0Cl6OK7UU1TkA5SYF_FZOXwaxu13j-d08Hqc5o@z>

> [!NOTE]
> Targeting `master` as we did in https://github.com/NixOS/nixpkgs/pull/567199 because most of the rebuilds are very small `tree-sitter` packages.

- Added new dependencies for tests
- Added new optional dependencies
- Disabled tests that are not about the module (CI, doc generation, etc...)
- Disabled some tests because of https://github.com/datamodel-code-generator/datamodel-code-generator/issues/7787. Will be re-enabled as soon as https://github.com/NixOS/nixpkgs/pull/585214 reaches `master`.
- Tests: Created a patch for `PYTHONPATH` usage.
- Tests: Created a patch for `inline-shapshot` (see https://github.com/datamodel-code-generator/datamodel-code-generator/issues/7792 for details).

Changelog: https://github.com/datamodel-code-generator/datamodel-code-generator/releases

> [!IMPORTANT]
> AI Disclosure: I've used Claude Opus 5.5 to navigate the project and fix tests. I'm reporting that because I know about https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#transparency but I think it may fall under Exemptions: "Use of AI tools for research, testing, debugging, or private review...".

Fixes: https://github.com/NixOS/nixpkgs/issues/588118, https://github.com/NixOS/nixpkgs/issues/572401

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/567856
base-commit: ffe81c1c3387509a8f9d2062a62847df3b723caf
