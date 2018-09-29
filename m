From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fceux: adding optional gtk ui
Date: Sat, 29 Sep 2018 23:21:16 +0000
Message-ID: <47543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47543
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Allow users to enable fceux's gtk2 UI - maybe this should be the default, as fceux seems difficult to use without it.

Before merging this, I hope someone can show if I'm actually able to use it correctly .. This seems like it should be pretty basic. Here's a script I'm trying to use with nix-shell to enable gtk:
```nix
with import ((builtins.getEnv "HOME") + "/workspace/nixpkgs") { }; # or:
# with import <nixpkgs> {};
let fceuxLocal = pkgs.fceux.override{enableGtk=true; gtk2=pkgs.gtk2;};
in stdenv.mkDerivation {
  name = "fceuxEnv";
  buildInputs = [ fceuxLocal ];
  src = null;
}
```
Attempt to use this ends in the following failure:
```
these derivations will be built:
  /nix/store/1d1c6r0i9vd3f5ykxvwbgr7ddfvxvxfx-fceux-2.2.3.drv
building '/nix/store/1d1c6r0i9vd3f5ykxvwbgr7ddfvxvxfx-fceux-2.2.3.drv'...
build input 1 does not exist
builder for '/nix/store/1d1c6r0i9vd3f5ykxvwbgr7ddfvxvxfx-fceux-2.2.3.drv' failed with exit code 1
error: build of '/nix/store/1d1c6r0i9vd3f5ykxvwbgr7ddfvxvxfx-fceux-2.2.3.drv' failed
```
It seems I've correctly specified my local nixpkgs in the nix-shell expression though.
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47543
base-commit: 02658a72760a7d137a3b0e47812da137ad0a8e03
