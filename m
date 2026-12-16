From: "juanibiapina" <juanibiapina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] but: 0.22.3 -> 0.23.7
Date: Wed, 16 Dec 2026 17:01:52 +0000
Message-ID: <603275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603275
X-GitHub-Login: juanibiapina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216170152.cmCal_jO_bOxTL_--Vw7A_26Ku-HDraaUfNVnNRkEfc@z>

Since #537108, cargoSetupHook forces system libraries for -sys crates, and
`but` no longer builds: aws-lc-sys, libgit2-sys, onig_sys, libsqlite3-sys
and libz-sys can't find them. The first commit adds the missing inputs; the
second updates to 0.23.7.

Diff: https://github.com/gitbutlerapp/gitbutler/compare/release/0.22.3...release/0.23.7
Changelog: https://github.com/gitbutlerapp/gitbutler/releases/tag/release/0.23.7

I used pi with Opus 5.5 to make the changes. It's like a took a photo instead of painting it, I hope it's ok.

cc @Parry-97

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



Fixes #606013

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603275
base-commit: d89c8ad4a3291cbc78190f1e9e25e9bfc3309b16
