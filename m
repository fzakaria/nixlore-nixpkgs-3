From: "tokengeek" <tokengeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] brightbox-image: fix eval of build Brightbox image
Date: Fri, 02 Sep 2016 10:07:46 +0000
Message-ID: <18210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18210
X-GitHub-Login: tokengeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The change to use `makeBinPath` (74a3a2c) introduced a reference to `stdenv` which did not evaluate when attempting to build a NixOS Image for the Brightbox cloud.

Fixes: #18208 
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The change to use `makeBinPath` used `stdenv` which is undefined when
evaluating.

`lib` is already an input and can be used directly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18210
base-commit: d6dbe43af2aab0e371ea2eb57331da67f3f1ad34
