From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] MusE: add new package at version 3.0.2
Date: Sun, 24 Jun 2018 23:40:39 +0000
Message-ID: <42544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42544
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added MusE; an application for working with midi. Allowing recording
from midi instruments, playback and editing of midi files.

###### Motivation for this change
This program was not yet in nixpkgs

###### Things done
- Built on platform(s)
   - [ Y] NixOS
   - [ N] macOS
   - [ N] other Linux distributions
- [Y] Tested execution of all binary files (usually in `./result/bin/`)

executing `./result/bin/muse3` does not work because the program cannot find the qt plugins directory.
See [ttuegel's comment this issue](https://github.com/NixOS/nixpkgs/issues/24256#issuecomment-328349797)

What I did was run `nix-env -f ~/nixpkgs/ -e muse-sequencer-3.0.2` and then execute muse3 and test it.

- [ N] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ?] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42544
base-commit: 779d64f43d664392e057e4591c5c85d5ad4a5c94
