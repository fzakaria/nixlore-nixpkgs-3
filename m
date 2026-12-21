From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [26.11] dms: 1.8.0 -> 1.9.1
Date: Mon, 21 Dec 2026 02:32:24 +0000
Message-ID: <605320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605320
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221023224.8OCUg5oJZ2QQr3svRZZG8pq65J-AE9EJyFqQtHVeLrI@z>

## Things done

Manual backport of #594992 (dms: 1.8.0 -> 1.9.0) and #599701 (dms: 1.9.0 -> 1.9.1) to `release-26.11`.

The automatic backport of #599701 failed because it depends on #594992, whose bot backport (#602279) hasn't been merged yet. As suggested in https://github.com/NixOS/nixpkgs/pull/599701#is
suecomment-7883328400, this PR cherry-picks both bumps with `git cherry-pick -x`.

Fixes #602168.

I've been running this on NixOS 16.11 via an overlay that evaluates to the same derivation as this PR (bpzlwc9imkd6g8v23shmmwr90qwd4fwx-dms-1.9.1, linux x86_64) for a week now.

#602168 explains how this is acceptable for a release (one commit fixes a security issue, the other is a minor bump that fixes a regression). Both PRs were already tagged for backport.

Closes #602279. This includes that PR.

Cc: @claes @NickCao @Irgendeinwer

I used AI (Claude Opus 5.5) to do the cherry-picking and some testing. The code and commit messages is all from cherry-picked commits, so there's nowhere to put Assisted-By.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605320
base-commit: 1fbe61b5b2777efca71359c92e61e1a638760997
