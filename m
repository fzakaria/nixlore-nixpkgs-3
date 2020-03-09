From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hydra: 2020-02-06 -> 2020-03-04
Date: Mon, 09 Mar 2020 19:36:37 +0000
Message-ID: <82176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82176
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

:warning: I only tested the migration in a local setup and not yet on my Hydra instance.

Updates Hydra to the latest `master` (and `flake`) revision to incorporate the massive performance improvements.

Before this is mergable, the following things should be discussed:

* I had to split the sources for several hydra variants (a.k.a. flake-support, unstable and stable), however `hydra-stable` is currently broken since Hydra doesn't compile with nix 2.3. For now, I marked it as broken (since upstream uses `pkgs.nixFlakes` on Hydra), however we could fix it:
   * Pin Hydra with `nix-stable` to an older revision (and risking that it lacks appropriate maintenance).
   * Patch Hydra to support Nix 2.3 again (I actually attempted to do this today but this requires a bit more effort).
* A few weeks ago I was asked if this should be backported to 20.03. I think that it should since Graham provided pretty useful migration instructions and I played around with it locally and the migration feels pretty smooth. However that's up to our release managers.
* (out of scope) We should consider marking this package as deprecated for 20.09 or 21.03 (depending on when flakes will be stabilized) as there's no point in maintaining this package (in addition to the Nix expressions in `nixos/hydra`) as soon as flakes are out.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82176
base-commit: 75aec2aae373445d7e2020cf8e0ffc3de9250270
