From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/3]_We_don=E2=80=99t_need_so_many_opam_versions?=
Date: Sat, 05 Nov 2016 15:32:11 +0000
Message-ID: <20188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20188
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently in `nixpkgs` there are the following attributes that refer to the same `opam` toolset:

opam_1_0_0
opam_1_1
opam
ocamlPackages.opam_1_0_0
ocamlPackages.opam_1_1
ocamlPackages.opam
ocamlPackages_4_02.opam_1_0_0
ocamlPackages_4_02.opam_1_1
ocamlPackages_4_02.opam
ocamlPackages_4_03.opam_1_0_0
ocamlPackages_4_03.opam_1_1
ocamlPackages_4_03.opam
(and probably more)

There are two issues (in addition to the waste and confusion induced by this proliferation): first some are old versions that nobody needs (and I guess nobody uses); second building opam with different OCaml versions does not change its behaviour, so there is no need to have different builds of the same software in `nixpkgs`.

Therefore, this PR removes the legacy versions, and removes the `ocamlPackagesXXX.opam` attributes.

If one really needs to have an opam built with one specific version of OCaml, it is as usual possible to override the derivation, as in:

```
opam.override { ocaml = ocaml_4_03; }
```

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20188
base-commit: 8a31e0d2263bd08a9533a17189d593c7c9d47054
