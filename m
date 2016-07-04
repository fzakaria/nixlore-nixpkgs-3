From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mailutils: fix build break
Date: Mon, 04 Jul 2016 04:53:03 +0000
Message-ID: <16688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16688
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes #14606 
mailutils no longer allows to set the path to sendmail as a configuration option. Instead it is taken from "path.h"
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

See #14606 for the breakage. It is fixed by using default guile
Also addes support for fribidi, sasl, and gssapi

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16688
base-commit: 0da28e9cfac412fd0f748003a5054c8928e5446f
