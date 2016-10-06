From: "yotann" <yotann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] get_iplayer: 2.94 -> 2.97
Date: Thu, 06 Oct 2016 22:50:59 +0000
Message-ID: <19313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19313
X-GitHub-Login: yotann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New version. Also add metadata and add dependence on atomicparsley (recommended by upstream and used by default if available).

Removed VLC dependency and `patchPhase`. VLC is no longer used as of 2.95; the `patchPhase` formerly fixed get_iplayer's updater script, which was removed.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19313
base-commit: 874411c0e31bcd86afdd9657882cab5dcd6f36ea
