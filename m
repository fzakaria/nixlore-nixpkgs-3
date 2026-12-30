From: "sterfield" <sterfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] logseq_2: 2.0.2 -> 2.0.4
Date: Wed, 30 Dec 2026 21:39:58 +0000
Message-ID: <609584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609584
X-GitHub-Login: sterfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6) for the change and the testing part.

Bumping Logseq DB from version 2.0.2 to version 2.0.4

## Things done

[Release notes](https://github.com/logseq/logseq/releases/tag/2.0.4) ([full change list](https://github.com/logseq/logseq/compare/2.0.2...2.0.4)).

- regenerating the `node-abi` patch that was [used before](https://github.com/NixOS/nixpkgs/commit/b2ec4226d084bf3fa3a44afac173f3ea827edd17#diff-fe700b59db42d571bd2661a4bd572d4a7463739095e749407fbf1ae2104e8ceb), just for the new 2.0.4 version. Upstream original file was modified, so the patch had to be regenerated.
- updating hashes

Tests : build and launching the desktop app, creating a graph then a few pages. macOS version untested.

Note that the `logseq` CLI will crash on some actions but this bug is present in the previous version. This is fixed [in another PR](https://github.com/NixOS/nixpkgs/pull/609573)

Also note that I kept Electron 43 for consistency but it's [EOL on the 5th of Jan.](https://releases.electronjs.org/schedule) This could be updated in a subsequent PR.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/609584
base-commit: 93853cb602c320f4ef84bcb26cef02fc99844987
