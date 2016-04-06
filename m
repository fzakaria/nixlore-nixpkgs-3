From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] taskserver: integrate pki scripts
Date: Wed, 06 Apr 2016 21:53:32 +0000
Message-ID: <14506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14506
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR integrates the `pki` convenience scripts into the taskserver package.

In the patchPhase all scripts related to generating a CA for taskwarrior are written into share/taskd and patched to actually work within nixos environment.
###### Things done:
- [x] Tested using sandboxing
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

I saw there is an open PR #14476 for integrating the whole taskserver into nixpks - still i think providing the original scripts as described in the official documentation.

cc @matthiasbeyer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14506
base-commit: d2d3ef953e191bf0f3465dd422f6e4433822b12b
