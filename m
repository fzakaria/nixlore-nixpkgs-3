From: "vyorkin" <vyorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ocamlPackages.ocaml-protoc: init at 1.2.0
Date: Tue, 17 Sep 2019 13:15:36 +0000
Message-ID: <68962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68962
X-GitHub-Login: vyorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds [ocaml-protoc](https://github.com/mransan/ocaml-protoc) -- A Protobuf Compiler for OCaml.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I had to use the `installPhase` attribute to replicate some of the installation steps mentioned it the `protoc`'s Makefile because the make install is broken for 1.2.0 (for example, there is no `lib.install.byte` in the Makefile that is mentioned here https://github.com/mransan/ocaml-protoc/blob/60d2d4dd55f73830e1bed603cc44d3420430632c/Makefile#L133)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68962
base-commit: e598c4001fda0088506cdc12bf8053705c46676d
