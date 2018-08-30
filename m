From: "xplat" <xplat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] findlib: make scripts using `#use "topfind"` work
Date: Thu, 30 Aug 2018 17:56:51 +0000
Message-ID: <45799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45799
X-GitHub-Login: xplat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Up to now packages that use Ocaml as a scripting language have needed special handholding to work in nix (see `pkgs/development/ocaml-modules/topkg` for instance, because `topfind` which is used by most of them to find libraries is installed as part of this package, not `ocaml` itself, and therefore isn't in the default library search path for the Ocaml toplevel.  This patch solves that issue by adding a setup hook to rewrite uses of `topfind` to use the full path.

This improves the situation for #16085 although it does not fully address interactive use.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45799
base-commit: 254bb9dc41fe957f86fc3640137f06463d111c7b
