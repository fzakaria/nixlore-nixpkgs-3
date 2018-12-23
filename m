From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ue4demos: fix download URLs
Date: Sun, 23 Dec 2018 22:35:49 +0000
Message-ID: <52743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52743
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

http://ue4linux.raxxy.com/ has been down for a while.

I mirrored the demos to https://ludios.org/mirror/ue4demos/ because Wayback transfer speeds can be slow.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Test with
```
NIXPKGS_ALLOW_UNFREE=1 nix-env -iA \
    ue4demos.tappy_chicken \
    ue4demos.swing_ninja \
    ue4demos.card_game \
    ue4demos.vehicle_game \
    ue4demos.shooter_game \
    ue4demos.strategy_game \
    ue4demos.black_jack \
    ue4demos.landscape_mountains \
    ue4demos.matinee_demo \
    ue4demos.elemental_demo \
    ue4demos.effects_cave_demo \
    ue4demos.realistic_rendering \
    ue4demos.reflections_subway \
    ue4demos.scifi_hallway_demo \
    ue4demos.mobile_temple_demo \
    ue4demos.stylized_demo \
    ue4demos.blueprint_examples_demo
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52743
base-commit: 69ac3bf610709b52024da9a74d76b592f32fbde4
