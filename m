From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hostapd-2.6: libressl patches.
Date: Wed, 22 Feb 2017 01:39:38 +0000
Message-ID: <23067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23067
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Since updating to v2.6, `hostapd` has not been willing to build against `libressl`.

I have cherry-picked the `libressl` support commits from the upstream `hostapd` repo:
http://w1.fi/cgit/hostap/commit/?id=0d42179e1246f996d334c8bd18deca469fdb1add
http://w1.fi/cgit/hostap/commit/?id=df426738fb212d62b132d9bb447f0128194e00ab
http://w1.fi/cgit/hostap/commit/?id=b70d508c50e8e2d2b8fb96ae44ae10f84cf0c1ae

and added them to the patches list. This allows the build to complete, and the resulting build seems to work perfectly.

###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23067
base-commit: cb6d15549a58e1eb4b7607e95faaaaa2e020b553
