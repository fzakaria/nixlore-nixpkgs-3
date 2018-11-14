From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chicken: 4.13.0 -> 5.0.0
Date: Wed, 14 Nov 2018 03:42:01 +0000
Message-ID: <50341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50341
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

~~WIP because:~~

- this is a major breaking update.  is it worth keeping both versions, as with python 2/3?
  - no other packages in nixpkgs depend on it
  - build-support/fetchegg and egg2nix had to change for chicken-5, so the changes wouldn't be contained to one directory

**chicken 4 and 5 now coexist**

- ~~it still needs more testing~~

- ~~I had to update egg2nix for chicken-5, so it's currently fetching my fork until I hear back from upstream~~

**This should be fine as-is for now: https://github.com/the-kenny/egg2nix/pull/3**

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50341
base-commit: 9b3204d41b212587a6370ce25fad1b2f4d2389f7
