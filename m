From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocamlPackages.re: seq is not needed when OCaml >= 4.07
Date: Fri, 19 Apr 2019 09:20:54 +0000
Message-ID: <59876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59876
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Imitate opam which installs the real seq package only for OCaml < 4.07 and only a META file for OCaml >= 4.07.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I am not sure how to test the depending packages from the `ocaml-ng.ocamlPackages_4_07` package set. The ones from the default set (4.06) are unchanged and thus not rebuilt by `nix-review`.
I have tested a few depending packages though, including odoc.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59876
base-commit: 14fa46a3f86ff7078735ace35e0c7d84d7af6d0d
