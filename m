From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] retroarch: improvements
Date: Mon, 14 Mar 2016 00:17:03 +0000
Message-ID: <13903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13903
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS stable and unstable and latest
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`): 
  yes on stable. On both latest and unstable, the executable segfault and it has nothing to
  do with this change.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More
-  Added missing freedesktop items (`*.desktop` and icon).
  
  Note that for the moment, only added an `*.svg`
  icon as was the only available. It does not give
  us the best results (at least in xfce). We may decide
  later on to extract the content of the `*.ico` instead
  which is a bit more involved.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13903
base-commit: 34721289d95549d9d30fdc3d96abbcd9a5e33daf
