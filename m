From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv/native: add missing argument to fix build failure
Date: Wed, 02 Jan 2019 17:22:47 +0000
Message-ID: <53219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53219
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Adds missing `crossOverlays` argument to the native stdenv.  This fixes a build error when trying to do something like:
```nix
nixpkgs.localSystem = {
  system = "armv7l-linux";
  config = "armv7a-unknown-linux-gnueabihf";
  inherit platform;
};
```
I ran into this while trying to override the platform for an `armv7l` board to change the FPU; I get an error about an invalid argument without this patch.

Related to #48803

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

r? @matthewbauer (original PR)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53219
base-commit: af34745862d86a9dbc8151030f49704ad80d7344
