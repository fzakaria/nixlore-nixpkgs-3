From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libcommuni: 2016-03-23 -> 2016-08-17, communi 2016-01-03 -> 2016-08-19
Date: Mon, 29 Aug 2016 15:24:31 +0000
Message-ID: <18088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18088
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Build was broken (missing dependency in libcommuni) so I also updated it 
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I'm not sure about the RPATH thing here: after the build the executable contains RPATH entries to its store path and to the path where it was built (e.g. /tmp), then the fixupPhase removes the store RPATH entry, so i add it again in postFixup. Probably we should remove the build directory entry aswell?

cc maintainer @hrdinka

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18088
base-commit: 67c57a9ce53f1f488ab0fc355a4452feeb9c5a67
