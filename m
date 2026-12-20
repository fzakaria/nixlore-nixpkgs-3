From: "abhinav" <abhinav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git-spice: rename binary to match upstream
Date: Sun, 20 Dec 2026 01:39:45 +0000
Message-ID: <604896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604896
X-GitHub-Login: abhinav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220013945.Q88bdtsAcN33QOh3zWoIxa1guicIMitdlMAGNRPvzG8@z>

The git-spice binary was renamed from 'gs' to 'git-spice' in v0.24, and the compatibility alias 'gs' was removed in v0.25.

Ref:

- [0.24 release notes](https://github.com/abhinav/git-spice/blob/main/CHANGELOG.md#v0240---2026-02-22)
- [0.25 release notes](https://github.com/abhinav/git-spice/blob/main/CHANGELOG.md#v0250---2026-04-06)

This updates the git-spice derivation to the correct name for the installed binary.
This is a breaking change, but it matches a change made upstream 8 months ago.
```
❯ nix shell -f . git-spice
❯ git-spice --version
git-spice 0.33.0
Copyright (C) Abhinav Gupta
  <https://github.com/abhinav/git-spice>
This program comes with ABSOLUTELY NO WARRANTY
This is free software, and you are welcome to redistribute it
under certain conditions; see source for details.
❯ which git-spice
/nix/store/akl94pkf9njxb0c9sy3qnlk4y9a7ilaz-git-spice-0.33.0/bin/git-spice
❯ ls /nix/store/akl94pkf9njxb0c9sy3qnlk4y9a7ilaz-git-spice-0.33.0/bin/
git-spice
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604896
base-commit: 36b58143f7fb8c280877c2cc9e406cd5fb82d930
