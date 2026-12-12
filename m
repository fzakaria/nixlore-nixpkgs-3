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
Message-ID: <20261212213343.GHaPAsRxcgFFLV9nZXfVBxtQe8b1KS0qYV3v6br-Sgw@z>

`update-build-commit.sh` already fetches `/releases/latest` to get the latest stable tag. Letting `nix-update` run GitHub release discovery again with `--use-github-releases` fetches up to 1000 releases in pages of 100, each about 40 MB for `openai/codex`, and repeatedly fails on `r-ryantm` with [HTTP 504](https://nixpkgs-update-logs.nix-community.org/codex/2026-12-05.log) or [incomplete reads](https://nixpkgs-update-logs.nix-community.org/codex/2026-11-25.log).

Validate the `rust-vX.Y.Z` tag, set `version` and `buildCommit` from it in `update-build-commit.sh`, and pass `--version=skip` to `nix-update` in `package.nix` so it only refreshes the source and Cargo hashes for that version.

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
  - [x] Ran `nix-shell maintainers/scripts/update.nix --argstr package codex --argstr skip-prompt true` on x86_64-linux with `GITHUB_TOKEN` from a downgraded 0.175.0 tree. It updated cleanly to 0.177.4, with `version`, `buildCommit`, `src.hash` and `cargoHash` matching upstream `master` afterwards.
  - [x] Confirmed the same `codex` derivation as upstream `master` with `nix-instantiate --eval`, plus `nixfmt --check` and `bash -n` on the changed files. Codex itself was not built.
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

Assisted-by: OpenAI Codex (GPT-6.3-Astra) and OpenCode (Muse Ember 1.1 Free) · diagnosis, patch, review fixes, PR

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601543
base-commit: 6a59296c1cf00f803614f5562e958f280d9d1811
