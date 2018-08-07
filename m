From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/types: add the selectorFunction type
Date: Tue, 07 Aug 2018 10:09:55 +0000
Message-ID: <44601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44601
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This came out of https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-410894310.

This is used to type options like: `services.xserver.windowManager.xmonad.extraPackages` that specify functions that take an attribute set containing packages / plugins and return a list containing a selection of the values in this set.

###### Motivation for this change

The reason we need a dedicated type for this is to define the correct merge behaviour. Without the `selectorFunction` type merging multiple selector function option definitions results in an evaluation error.
The `selectorFunction` merges definitions by returning a new selector function that applies the selector functions of all the definitions to the given input and concatenates the results.

###### Bikeshedding

Instead of naming it `selectorFunction` we could name it `selector` which is shorter. However I opted for the former because it makes it immediately clear the value should be a function.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44601
base-commit: 8bd8c09f98ece814185a0e9b0285ac3c5e51d062
