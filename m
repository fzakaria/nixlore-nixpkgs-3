From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Search path fixes
Date: Wed, 13 Apr 2016 13:14:19 +0000
Message-ID: <14658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14658
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This mass-replaces `makeSearchPath` in tree to its multiple-outputs-aware versions. One such new generic version, `makeSearchPathOutputs`, was added. Existing functions were made aware, too.

EDIT: I've incorrectly said that I replaced `makeLibraryPath`

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14658
base-commit: b338187e71829bbf2c0a51bfd8db065864c62ab8
