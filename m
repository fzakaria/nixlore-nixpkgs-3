From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] subversion: fix apr-1 linking related to #14495
Date: Sat, 30 Apr 2016 15:58:46 +0000
Message-ID: <15111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15111
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I'm not sure yet what exactly is the source of the problem and why the update to binutils-2.26 broke the perl bindings, but this partly fixes #14495 (I think the remaining issue is multiple outputs related, will fix later). 

For reference, the problem seems to be a missing -lapr-1 flag on the LIBS part of the config in subversion/bindings/swig/perl/native/Makefile.PL(.in). If anyone more familiar with perl, makemaker or the subversion build can contribute a better fix, please do.

maintainers @edolstra @lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15111
base-commit: 9ec677867f57dcae4c46933665573509b648574c
