From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] codex: only refresh hashes in nix-update update step
Date: Sat, 12 Dec 2026 21:33:43 +0000
Message-ID: <601543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601543
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212213343.RbDVHooaIhS371UKq5F8NJeDXL9hGjNntECdJ3X3Zqk@z>

`update-build-commit.sh` already fetches `/releases/latest` to get `buildCommit`. Letting `nix-update` run GitHub release discovery again fetches the paginated `/releases?per_page=100` list, which exceeds 30 MB on `openai/codex` and repeatedly fails on `r-ryantm` with [HTTP 504](https://nixpkgs-update-logs.nix-community.org/codex/2026-12-05.log) or [incomplete reads](https://nixpkgs-update-logs.nix-community.org/codex/2026-11-25.log).

Validate the `rust-vX.Y.Z` tag from `/releases/latest`, set `version` with `update-source-version` in `update-build-commit.sh`, and pass `--version=skip` to `nix-update` so it only refreshes hashes and `buildCommit` and `version` match the same release.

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
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [x] Ran `nix-shell maintainers/scripts/update.nix --argstr package codex --argstr skip-prompt true` on x86_64-linux with `GITHUB_TOKEN` (0.175.0 -> 0.177.4, hashes matched master; second run at 0.177.4 also passed).
  - [x] Same `codex` derivation as upstream `master` (`nix-instantiate --eval`); `nixfmt --check`, `bash -n` passed. Codex was not built.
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

Assisted-by: OpenAI Codex (GPT-6.3-Astra) and OpenCode (Muse Ember 1.1 Free)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601543
base-commit: ba399c2b97e7e38c17fa0ed33148210a2372df78
