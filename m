From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] facetimehd: unstable-2016-10-09 -> unstable-2019-12-10 for kernels > 4.8
Date: Fri, 17 Jan 2020 08:33:47 +0000
Message-ID: <77888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77888
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Facetimehd driver wouldn't load correctly when running the latest stable kernel as per https://github.com/patjak/bcwc_pcie/issues/143

If `boot.kernelPackages = pkgs.linuxPackages_latest;` is set I'd get this dmesg output:
```
[   62.729904] facetimehd: probe of 0000:02:00.0 failed with error -22
```
on a Macbook Pro 12,1

###### Things done
Bumped the https://github.com/patjak/bcwc_pcie driver to latest commit in said repo.
This enabled my facetime webcam to function again.

###### Other
I've tried to follow the rules for contributing. Please tell me if there's anything I need to change/do differently :)

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77888
base-commit: 39700a65ef75e473f46270e07238cabff0462631
