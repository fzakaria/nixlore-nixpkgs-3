From: "pukkamustard" <pukkamustard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocamlPackages: Use lib.makeScope
Date: Thu, 03 Jan 2019 23:15:13 +0000
Message-ID: <53357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53357
X-GitHub-Login: pukkamustard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Simplify by using `lib.makeScope` (similar to https://github.com/NixOS/nixpkgs/pull/43104 and https://github.com/NixOS/nixpkgs/pull/33600).

Also stop exposing `mkOcamlPackages` as there is now a `ocamlPackages.overrideScope'` which can solve the use-case (https://github.com/NixOS/nixpkgs/pull/19605).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53357
base-commit: 22f0e9fb2763ecca6e1492874f29a6beea939959
