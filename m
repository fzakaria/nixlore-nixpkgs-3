From: "TimPut" <TimPut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openmvs: build with CGAL 4.12
Date: Mon, 25 Jun 2018 22:40:31 +0000
Message-ID: <42590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42590
X-GitHub-Login: TimPut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Changes to the folder structure of new versions of CGAL broke building of this package.

###### Things done
added explicit CMAKE declaration of CGAL library location.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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

~~NOTE: This fixes the building of the package, but in order to run the binaries I needed to manually append the location of the openMVS .so files in the nix/store/ to my LD_LIBRARY_PATH environment variable. This is clearly not a complete solution. I'd appreciate it if anyone can direct me towards the correct way to fix the binaries.~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42590
base-commit: 978397d358ba94791bef736f19d3171a13bc03dc
