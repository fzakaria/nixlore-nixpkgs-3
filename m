From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Cherry-pick eCryptfs test & kernel-fix to release-16.03
Date: Sat, 23 Jul 2016 22:38:25 +0000
Message-ID: <17219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17219
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
#16766 is also affecting `release-16.03` as `4.4.14` was ported to it. This PR adds both the test and the fix to the branch.
###### Things done

Successfully ran `nix-build <nixos/release.nix> -A tests.ecryptfs` locally.
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @pippijn @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17219
base-commit: 502de3d6e3871c80c26347b8b8acac10f2330207
