From: "reltuk" <reltuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gradle: Fix gradle-2.12 on Linux to find libstdc++.so.6 reference.
Date: Wed, 30 Mar 2016 22:21:57 +0000
Message-ID: <14326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14326
X-GitHub-Login: reltuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [X] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [X] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Supersedes https://github.com/NixOS/nixpkgs/pull/11915

Unfortunately, gradle-2.12 on OS X continues to have to a dynamic library dependency on /usr/lib/libstdc++.6.dylib. I don't know how to fix that.

This is my first contribution to nixpkgs and I'm new to nix{,os,pkgs} --- please educate on whitespace, formatting, shell script idioms, etc.

cc @NeQuissimus @vcunat @copumpkin as interested parties on #11915.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14326
base-commit: 17f41a799699480135bc19a4971aa0c957a85b33
