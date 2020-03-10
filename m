From: "kwshi" <kwshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ocamlPackages.jupyter: init at f886e34
Date: Tue, 10 Mar 2020 00:19:14 +0000
Message-ID: <82203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82203
X-GitHub-Login: kwshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `jupyter` NixOS module allows [creation of custom kernels](https://nixos.org/nixos/options.html#services.jupyter.kernels).  [OCaml](https://ocaml.org/) is a popular functional programming language and [OCaml Jupyter](https://github.com/akabe/ocaml-jupyter) is a popular OCaml kernel for the Jupyter notebook server.  This PR adds the OCaml Jupyter kernel to `ocamlPackages`, making it possible to create custom OCaml kernels for NixOS-run Jupyter servers.

###### Things done

(This is my first attempt at contributing to nixpkgs, so please let me know what I can/should be doing better!)

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82203
base-commit: f991762ea1345d850c06cd9947700f3b08a12616
