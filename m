From: "kylewlacy" <kylewlacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plex-media-player: init at 2.14.1
Date: Fri, 20 Jul 2018 06:02:18 +0000
Message-ID: <43839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43839
X-GitHub-Login: kylewlacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds the official "next generation" [Plex Media Player](https://github.com/plexinc/plex-media-player) client. It pairs well with `plex-media-server`, which is already in Nixpkgs!

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

(PMP's build system is fairly complicated since it downloads CMake bundles that download _other_ files at build time. In the same vein as the AUR pacakge, and to ensure the build works during sandboxed builds, all of the downloaded files are fetched _before_ building, using `fetchurl`. If anyone has any suggestions for refactoring the `preConfigure` step, I'm open to ideas!)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43839
base-commit: 5fba38d65c895b3de627711533b68efcb1b83133
