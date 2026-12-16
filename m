From: "sebsgent" <sebsgent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.11] clightning: 26.06.10 -> 26.06.12
Date: Wed, 16 Dec 2026 17:45:09 +0000
Message-ID: <603301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603301
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ElementsProject/lightning/releases/tag/v26.06.12
https://github.com/ElementsProject/lightning/blob/v26.06.12/CHANGELOG.md
https://github.com/ElementsProject/lightning/compare/v26.06.10...v26.06.12

Upstream (v26.06.12 release notes):
> This 26.06.12 point release fixes a bug that could make `lightningd` use a huge amount of memory and CPU and stop responding after a restart, plus a channel that could stay stuck waiting for lockin. It ships together with v26.12.1, which carries the same fixes. We recommend upgrading, especially if you have channels that closed recently and are still being resolved on chain.

Supersedes: #602841
Master: #603300

Commit trailer:
```
Not-cherry-picked-because: master moves to the 26.12 major release instead (26.12.1); 26.06.12 is the upstream point release for the 26.06 line
```
AI disclosure: prepared with Claude Code (Claude Opus 5.5); see `Assisted-by:` trailer.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/603301
base-commit: 47e3f0d9aafe32bfee0da74b5492bf0740bc31b2
