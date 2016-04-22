From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wrapPython: drop python suffixes
Date: Fri, 22 Apr 2016 16:36:20 +0000
Message-ID: <14900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14900
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This fixes situations when the shebang is `#!/usr/bin/env python3` (notice the `3` suffix). If it's the case, it would be incorrectly replaced to `#!/nix/store/...../bin/python3.4m3` (for example). I'm not sure that's the best fix, however -- maybe this regexp breaks some valid cases.

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14900
base-commit: 48195dd2becfa820353e900ba05737b4fce1b466
