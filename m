From: "swsammy" <swsammy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchgit, nix-prefetch-git: add SHA-256 Git repository support
Date: Sun, 27 Dec 2026 00:37:46 +0000
Message-ID: <607830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607830
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following up on #584087 (cc @me-and @ShamrockLee)

## Problem

`nix-prefetch-git` runs plain `git init` before `git fetch`, which fails whenever Git's default object format doesn't match the remote:
- SHA-256 repos on Git v2 (e.g. `nix-prefetch-git https://github.com/xokdvium/test-sha256`) fail with `fatal: mismatched algorithms: client sha1; server sha256` (#584087).
- SHA-1 repos on Git v3 (`git.override { withBreakingChanges = true; }` on `2.98.0-rc2`, or `GIT_DEFAULT_HASH=sha256`) fail with `fatal: mismatched algorithms: client sha256; server sha1` (#589545).

Passing `--object-format=<sha1|sha256>` explicitly to `git init` fixes both directions.

## Change

- **`nix-prefetch-git`:**
  - Add validated `--object-format <sha1|sha256>` and always pass `--object-format` to `git init`.
  - When omitted, infer format from a 40- or 64-char lowercase hex commit hash (matching `clone_user_rev`'s precedence: `HEAD`/`refs/*` → ref, lowercase `[0-9a-f]+` → hash, else `refs/tags/$rev`); otherwise probe via `git -c "remote.origin.url=$url" ls-remote` (with `GIT_CEILING_DIRECTORIES` to block enclosing-repo discovery, narrowed to `--tags`/`--branches` + ref when known, and `read < <(...)` to avoid `SIGPIPE` under `pipefail`).
  - Move `http_proxy` / `FETCHGIT_HTTP_PROXIES` config before the probe so `ls-remote` honors proxies.
  - Refuse `make_deterministic_repo` (`leaveDotGit = true`) on non-SHA-1 repos with exit 65 (`EX_DATAERR`) before removing `.git/config` (and ahead of the reftable guard), pointing to `leaveDotGit = false`. SHA-1 `.git` handling is unchanged.
- **`fetchgit`:** Add `objectFormat ? null` (`"sha1"` / `"sha256"`), auto-derived from 40- or 64-char lowercase hex `rev` when `null`, forwarded via `--object-format`.
- **Tests & docs:** Add hermetic offline `file://` SHA-1/SHA-256 superproject + submodule tests in `tests.nix`; update `fetchers.chapter.md` and `rl-2705.section.md`.

## Scope

- Zero mass rebuilds (`fetchgit` is a FOD and existing `outPath`s are unchanged; targets `master`).
- Derived fetchers (`fetchFromGitHub`, etc.) forward unknown args on their git path; `fetchgithub/default.nix` is untouched so `objectFormat` matches `fetchTags`/`branchName`.
- `leaveDotGit = true` on SHA-256 repos is refused per #584087 consensus; SHA-1 reftables (#571319) are out of scope.
- A 40-char abbreviated SHA-256 hash needs explicit `objectFormat = "sha256"` / `--object-format sha256`.

## Verification (on `4b3989a61960`, `x86_64-linux`)

- `bash -n`, `nixfmt --check`, `git diff --check`, and `outPath` equality vs `master`: passed.
- All 37 `tests.fetchgit` (27 existing, zero SHA-1 hash drift + 10 new offline tests): passed.
- Live `https://github.com/xokdvium/test-sha256` (`nix-prefetch-git`, `fetchgit`, `fetchFromGitHub` with/without `forceFetchGit = true`): passed.
- Git `2.98.0-rc2` (`withBreakingChanges = true`): `collect-rev` (#589545 repro), `simple-tag`, `sha1-rev`, `sha256-rev`, `sha256-tag`, `sha256-object-format`, `prefetch-git-object-format`: passed.
- 3,000-ref local SHA-256 `SIGPIPE` check and Nixpkgs manual build (`doc`): passed.

AI disclosure: Antigravity (Gemini 4 Neon) and Claude Code (Claude Fable 5.2) assisted with implementing and testing this change; I reviewed the diff and ran the checks above.

Resolves #584087
Resolves #589545

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/607830
base-commit: 997267ec29a93cd1277d446aae416848b928582e
