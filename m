From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] syncthing: Fix systemd service
Date: Tue, 25 Dec 2018 18:00:02 +0000
Message-ID: <52852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52852
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

On some systems I tend to run syncthing only as a user, e.g.:
```
  services.syncthing = {
    enable = true;
    systemService = false;
  };
```
I have noticed recently that the syncthing service was missing. It appears that due to a refactoring, the syncthing package has now multiple outputs (bin and out). This PR:

1. Fixes the executable paths in the systemd service files to the bin output.
2. Includes both outputs in `systemd.packages` (`bin` to have the executables in /nix/store and `out` to include properly the systemd files - the latter was the reason that the syncthing service was missing)
3. Stops creating service users if syncthing is not a system service.

I am still unsure whether to include syncthing.bin in `systemd.packages`, let me know if we can do it in another way, e.g. include it in `system.extraDependencies`.

Pinging @Mic92 since he refactored the syncthing package to use `buildGoPackage` in 643fabf8ea58f622943f6b90b43e9fb236bf35bc.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52852
base-commit: 82efd22fbc6ab0acf69ad553832d79c9e51cd0e0
