From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Tidy up the Coq package sets
Date: Sat, 16 Dec 2017 11:42:49 +0000
Message-ID: <32737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32737
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See discussion of #30698.
cc/ @maximedenes @jwiegley @Zimmi48

There are three (3) `coqPackages_XX` set, one for each version of Coq (8.5, 8.6, 8.7); there are all built from the same function `mkCoqPackages`.

Before this PR, this sets all have the same attributes but many libraries are not compatible with all these versions of Coq. Therefore, many derivations in these sets are broken: they either fail at evaluation or at build time. It makes difficult to know what are the available libraries in `nixpkgs` and whether something is broken by mistake or by design.

The goal of this PR is that all attributes evaluate and build. Here is how it is achieved:

 0. Move most Coq-related stuff in a dedicated file `pkgs/top-level/coq-packages.nix`, available through the `coqLib` attribute.
 1. Add to most Coq library derivations a `meta.compatibleCoqVersions` attributes: it is a function from version strings to booleans and tells whether said version is compatible with said library. If this attribute is missing, it means that the library is compatible with all versions (i.e., defaults to `_: true`).
 2. At the end of the fixed point computation, the (recursive) attribute set `coqPackages_XX` is filtered to keep only those attributes that are compatible with the corresponding Coq version.

NB: I intended to do the filtering during the fixed point computation, but run into infinite loops. It’s probably not a big deal but I wished I understood what’s going on…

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
GitHub: https://github.com/NixOS/nixpkgs/pull/32737
base-commit: 3b367119ee2fbdc63abfab1047bd5bafdcaafb20
