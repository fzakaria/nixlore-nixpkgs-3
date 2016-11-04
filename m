From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocamlPackage.ppx_import: init at 1.1
Date: Fri, 04 Nov 2016 17:34:19 +0000
Message-ID: <20164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20164
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I am introducing this new OCaml package because I wanted to compile https://github.com/ejgallego/coq-serapi with Nix (without Opam).
I am not sure if coq-serapi should be introduced as well in nixpkgs. I feel that it might be still a bit early in development and additionally it depends on Coq 8.6 (which has not yet been added to nixpkgs, which is normal since the beta hasn't yet been published).

###### Difficulties encountered

That's the first time I'm adding an OCaml package to nixpkgs. I have followed the example of ppx_deriving which is another package by the same author (@whitequark) which is already in nixpkgs. However the installation procedure needs to be different because the Makefile has no install target. I have the following install phase which seem to do the right thing but might not follow standard guidelines (I have no experience with `ocamlfind install`):
```
    mv _build/src/ppx_import.native _build/src/ppx_import
    ocamlfind install ppx_import _build/doc/* _build/pkg/META _build/src/ppx_import
```

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` N/A
- Tested execution of all binary files (usually in `./result/bin/`) N/A
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I have compiled successfully coq-serapi with this but I don't know how to test it further.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20164
base-commit: 632282300a9ecbdd8506554aa04c516c64994c84
