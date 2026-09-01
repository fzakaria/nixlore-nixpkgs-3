From: "avivsinai" <avivsinai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bkt-bitbucket: init at 0.43.1
Date: Tue, 01 Sep 2026 11:23:17 +0000
Message-ID: <558761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558761
X-GitHub-Login: avivsinai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260901112317.bHChwBh4UQ-omyM0xSUX_9qlXLmDrz93res0HI6i-7M@z>

Adds `bkt-bitbucket`: a `gh`-style CLI for Bitbucket Cloud and Bitbucket Data Center (repositories, pull requests, branches, pipelines), installing the `bkt` binary. Homepage: https://github.com/avivsinai/bitbucket-cli

Naming: both natural attribute names are taken by unrelated projects — `bkt` (subprocess caching tool) and `bitbucket-cli` (swisscom's Bitbucket Enterprise CLI) — hence `bkt-bitbucket`. `meta.description` and `longDescription` disambiguate.

Notes for reviewers:
- I am the upstream author (self-packaging), added to `maintainer-list.nix` in the first commit.
- Source builds intentionally do not embed Bitbucket Cloud OAuth client credentials (those are only in upstream's official release binaries); Cloud login works via `bkt auth login --kind cloud --web-token` or user-supplied `BKT_OAUTH_CLIENT_ID`/`BKT_OAUTH_CLIENT_SECRET`. Data Center auth is unaffected.
- `passthru.updateScript = nix-update-script` for automated updates; `versionCheckHook` enabled via `doInstallCheck`.

Automation/AI disclosure: this PR was prepared with Claude Code (model claude-fable-5) under my direction and review; commits carry `Assisted-by:` trailers per the automation/AI policy. The package definition was built and its install check run locally before submission.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/` (tested locally at 0.31.1: `bkt --version` via versionCheckHook, `bkt --help` exits 0. The 0.43.1 bump was not built with Nix locally: the source hash was reproduced with a NAR hasher validated against the 0.31.1 hash, and the vendorHash matches the upstream flake build of v0.43.1 on the same Go 1.26.)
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/558761
base-commit: ad05d8c18dc407343bc23d365231df4b88c34cdd
