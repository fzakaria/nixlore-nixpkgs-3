From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xorg: switch to current glamor driver
Date: Sat, 30 Jul 2016 11:53:20 +0000
Message-ID: <17378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17378
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See #17327.  At the moment, we include glamor from the `glamor-egl` tarball.  This version is out of date (last update was two years ago).  Since xorg-server 1.16.0, glamor has instead been included in the xorg-server package.  This PR enables glamor in xorgserver.  As a result, the modesetting driver now works with glamor acceleration.
- There are two changes to `xorg/default.nix`: removal of glamoregl, and replacing glamoregl by xorgserver in build inputs.  I tried to regenerate it using the perl script, but it looks like there have been manual changes in the meantime.

cc @vcunat 
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17378
base-commit: aa69c4a5df941373121b4b829df141e2332ab078
