From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] utop: automatically populate the CAML_LD_LIBRARY_PATH env. variable
Date: Wed, 14 Feb 2018 22:00:34 +0000
Message-ID: <34981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34981
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#34931: it is not convenient to use `utop`, as dynamically linked shared libraries cannot be found.

These libraries are searched in the directories listed in the `CAML_LD_LIBRARY_PATH` environment variable (see https://github.com/diml/utop#common-error for details).

This PR adds a setup-hook to the `utop` derivation; this hook automatically populates the `CAML_LD_LIBRARY_PATH` variable. Thus, in a shell with `utop`, `findlib` and some OCaml libraries with DLLs, that variable will be appropriately set, and dynamic loading (aka `#require "…";;`) will work.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34981
base-commit: 16fa6f59f77fd635665ba719e278bc673ceb1d9e
