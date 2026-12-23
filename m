From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] gam: 7.43.04 -> 7.57.03
Date: Wed, 23 Dec 2026 20:52:39 +0000
Message-ID: <606632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606632
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223205239.MyvJsr-U2uUvETraoIxaHn_Upusp5QmvO2HsoDhyshY@z>

Bump gam 7.43.04 -> 7.57.03. Add some lite checks, move to a cleaner XDG directories override.

changelog: https://github.com/GAM-team/GAM/releases/tag/v7.57.03 and https://github.com/GAM-team/GAM/blob/v7.57.03/src/GamUpdate.txt#L1-L703

Supersedes #581137 and #577133.

## Things done

- Added the new modern-httplib2 dependency
- No longer ships its own CA store, and uses nixpkgs' through certifi #576541, #576542
- `GAMCFGDIR`, `GAMCACHEDIR` and `GAMDRIVEDIR` set by the user now work. New configs download to `XDG_DOWNLOAD_DIR` or `~/Downloads`, not the folder GAM was first run from.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

> AI use: Claude Code (Claude Opus 5.6) helped with the changes, fully human reviewed. Commit and PR descriptions are human not AI written.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606632
base-commit: 1b1c8d9013326c1bb2541dd1c5c3b6e0c53de1ca
