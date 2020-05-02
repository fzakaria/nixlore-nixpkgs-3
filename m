From: "shatsky" <shatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plasma5.kwin: add mesa dependency
Date: Sat, 02 May 2020 21:50:18 +0000
Message-ID: <86615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86615
X-GitHub-Login: shatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mesa provides libgbm required to build kwin_wayland drm backend with hw accel (compositing&clients)

###### Motivation for this change
This is required to get Plasma Wayland working on NixOS. See https://github.com/NixOS/nixpkgs/issues/43757#issuecomment-620639079

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after); 1477060368->1477108696
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

To be precise I've tested not this commit but the local one; I've branched from recent nixos-20.03 commit which my system is built from and applied the same patch. I hope it's OK.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86615
base-commit: d6fcf36e47839eea3acb854c2831b49b6aa03d98
