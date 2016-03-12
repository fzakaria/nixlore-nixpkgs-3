From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] python-sipsimple: 2.6.0 -> 3.0.0 (with all dependencies)
Date: Sat, 12 Mar 2016 11:40:59 +0000
Message-ID: <13858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13858
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgraded 5 Python depencies for Blink Qt (now itself broken) to their current versions. Each dependency has a separate commit. 

Also, because upstream deletes tarballs, moved to directly fetching from the respective upstream darcs repository. One exception: sipsimple cannot yet be fetched from original darcs repo because there is a darcs get flag (--set-scripts-executable) that needs to be set according to [1], and fetchdarcs doesn't seem to be able to do that ...

[1] http://sipsimpleclient.org/projects/sipsimpleclient/wiki/SipInstallation
###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @pSub : Blink 2.0.0 has been released, these dependencies are required. As old tarball has been removed upstream (as before), I intend to follow the similar recipe of moving to the upstream darcs repo (now building, will commit separately)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13858
base-commit: 2a288ad435be06b68ff90bc768bc512b9094d29a
