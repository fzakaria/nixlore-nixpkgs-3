From: "paulfariello" <paulfariello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add openathlete pkg and module
Date: Thu, 26 Nov 2026 16:06:06 +0000
Message-ID: <593704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593704
X-GitHub-Login: paulfariello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126160606.CHxcFP7nt2qDZLhFE3hbJaP_x_B9ov-kwDZAFDUDjfM@z>

Add OpenAthlete package and module.

OpenAthlete is an opensource (AGPL-3.0) training web app.

https://openathlete.org/

AI disclosure: this PR were done with help of Claude Code with Sonnet 5.5. Covering: initial code production, git history, multiple review, manual review by myself that brought corrections.
Every line has been manually reviewed by myself. I do understand and endorse every thing in this PR.
This description has been manually written by me :)

This PR contains both the package and the module. The module rely on postgres and redis. Postgres is the only supported database by Openathlete (thus we don't offer to choose another db backend).

One important point, it rely on pnpm 10 since version 9 was removed from nixpkgs *but* upstream openathlete requires pnpm 9. Patching package.json to match version 10 seems to have it working fine. Currently discussing with upstream to allow pnpm 10.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [x] Module addition: when adding a new NixOS module.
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

Concerning the aarch64-linux, I'm waiting to have access to this kind of arch in order to test that pkg.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/593704
base-commit: 91e27c4a7d9d9cef2cc62a17be4ebed3edf321ed
