From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] Reorganize ocaml packages
Date: Mon, 19 Sep 2016 18:31:38 +0000
Message-ID: <18765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18765
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Tidy current ocaml package system up a bit.

All package definitions and `ocaml` compiler itself were moved from the big function `mkOcamlPackages` inside the `all-packages.nix` file to `ocaml-packages.nix`.

Now you have to use `ocaml-ng.ocamlPackages_${version}` (or default `ocamlPackages`) to specify which version you need in top-level, like:
- `somepackage = ocaml-ng.ocamlPackages_4_02.somepackage;` for internal `somepackage` in `ocaml-packages.nix`
- or overrides `ocamlPackages = ocaml-ng.ocamlPackages_4_02` for packages that use other `langPackages` aside of ocaml one (like `xen`, `fstar`).

So now for "internal" packages write their bare dependencies and (like it was before) choose the version you need in `all-packages`.
For other packages pass in the `ocamlPackages_version` you need.

Now there's a sort of division in `ocamlPackages` for "libs" and "apps', the former contains definitions from the old `mkOcamlPackages` function, and the latter contains derivations which use only ocaml packages and were moved there from `all-packages.nix`.

Old top-level definitions like `ocaml_3_12_1` or `ocamlPackages_3_12_1` are in `aliases.nix` as a (temporary) compatibility measure.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

There's currently some ocaml work going on in #18572, so some changes will be required either there or in this PR, depending on what is merged first.
сс @vbgl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18765
base-commit: 8967a3f7981ad0d029a0057a4493701398893ad2
