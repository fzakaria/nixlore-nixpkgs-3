From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Clean sqlalchemy legacy
Date: Mon, 21 Mar 2016 22:48:57 +0000
Message-ID: <14110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14110
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [X] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

This is a first attempt to fix #14026

`pkgs.buildbot` still explicitly require `sqlalchemy7`:
``` python
    setup_args['install_requires'] += [
        # sqlalchemy-0.8 betas show issues with sqlalchemy-0.7.2, so stick to 0.7.10
        'sqlalchemy >= 0.6, <= 0.7.10',
        # buildbot depends on sqlalchemy internals, and this is the tested
        # version.
        'sqlalchemy-migrate==0.7.2',
```
I did not update `virt-manager` that still require `sqlalchgemy_migrate_0_7`. Further testing is required before bumping the decency.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14110
base-commit: fbdcbaf25c197cc71e1e2276306f50d4e8b966c4
