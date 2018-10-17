From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/pulseaudio: Add extraModules config option
Date: Wed, 17 Oct 2018 19:11:57 +0000
Message-ID: <48639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48639
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Previously the method to use `pulseaudio-modules-bt` was very hacky.
With this PR the mechanism to use out-of-tree PA modules becomes:
```nix
  hardware.pulseaudio = {
    enable = true;
    extraModules = [ pkgs.pulseaudio-modules-bt ];
    package = pkgs.pulseaudioFull;
  };
```
The caveats are that any derivations in `extraModules` is expected to follow the same directory structure as `pulseaudio` does internally, that is:
```nix
"lib/pulse-${pulseaudio.version}/modules/module.so"
```
and the derivation is expected to take an argument `pulseaudio` that is the package specified in `hardware.pulseaudio.package`.
Any `extraModules` are built with the specified package as an override.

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

cc @teto @lovek323

edit: Additional documentation for any archeologists.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48639
base-commit: 1c7d38bcfbf5a27fe3df9cefa1dac5864e492075
