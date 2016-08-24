From: "myguidingstar-zz" <myguidingstar-zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yelp: refactor build inputs
Date: Wed, 24 Aug 2016 07:01:50 +0000
Message-ID: <17950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17950
X-GitHub-Login: myguidingstar-zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`yelp` needs `groff` in order to read man pages. Otherwise it will complain:

```
man: can't execute groff: No such file or directory
man: command exited with status 255: /nix/store/cs79m7g52zj8wckk0i6m47n6h3ig3x0n-man-db-2.7.5/libexec/man-db/zsoelim | /nix/store/cs79m7g52zj8wckk0i6m47n6h3ig3x0n-man-db-2.7.5/libexec/man-db/manconv -f UTF-8:ISO-8859-1 -t ISO-8859-1//IGNORE | /nix/store/iz15ap0a194gz28p0ry0lfbkjnjzqmrd-groff-1.22.3/bin/tbl | groff -mandoc -Z -rLL=100n -rLT=100n -Tutf8
```
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17950
base-commit: 3374aa25bceefb1794bad22cdce7cc3a054f8baf
