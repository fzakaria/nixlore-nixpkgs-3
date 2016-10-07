From: "jhhuh" <jhhuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/5]_bup-0.28.1:_A_fix_for_darwin._Unmatched_patch_remov?= =?utf-8?q?ed_(already_merged=E2=80=A6?=
Date: Fri, 07 Oct 2016 16:03:15 +0000
Message-ID: <19332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19332
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To fix broken build in osx. {acl,pyxattr,fuse} are removed for OS X. Previously added obsolete patch for darwin system is removed.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

… in the current release). {pyxattr,acl,fuse} are removed from the dependencies for OSX

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19332
base-commit: b061b12adc11e5170c7dc8970058bfeed7154291
