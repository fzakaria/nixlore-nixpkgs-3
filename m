From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Ipfs: prepare for autoMigrate fix
Date: Sat, 30 Sep 2017 01:20:49 +0000
Message-ID: <29942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29942
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was trying the dev branch of ipfs v0.11 and found that the `services.ipfs.autoMigrate` option was broken. The daemon tries to download and run a golang binary that is improperly linked and can't even be `patchelf`ed, not to mention the pre-start script fails before it even gets to that point, because of the repo version mismatch.

The best approach I see right now is do the migration automatically ourselves, rather than relying on the daemon's fault-prone internal method. The first step is to detect the actual ipfs repo version by looking at `/var/lib/ipfs/version`, then determining the version the installed binary wants (hard, since `ipfs version --all` refuses to run, IIRC, which may be an upstream bug that needs to be filed). Finally, we can run the appropriate X-to-Y binaries, in order, provided in the new `ipfs-migrator` package, to get to the correct version, then launch the daemon.

###### Things done

I've disabled the `autoMigrate` option in `services.ipfs`. I'm including a build of the migration tools so that re-adding the `autoMigrate` feature is easier on whomever ends up fixing the option. 

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29942
base-commit: 3db9841d3469ce08886f013c3d6a1827c04055de
