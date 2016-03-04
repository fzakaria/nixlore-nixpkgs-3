From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-daemon: change default to `useChroot = true`
Date: Fri, 04 Mar 2016 14:38:14 +0000
Message-ID: <13676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13676
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [ ] Built on platform(s): NixOS / OSX / Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Is there any reasons that we don't enable sandboxed builds by default ?

I suppose that when they were first introduced, a lot of work was needed to cleanup all the packages.
Now that hydra has been building packages with sandboxing by default a lot of the issues have been caught and fixed.

What do you think ?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13676
base-commit: e2372a4183409920050771e7dc527ca031f05144
