From: "bts" <bts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] isl: add 0.20
Date: Sun, 18 Nov 2018 23:11:47 +0000
Message-ID: <50642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50642
X-GitHub-Login: bts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I need version 0.20 for a project, and I noticed that only 0.17.1 is in nixpkgs.

There are now many versions of this library in nixpkgs:

* `isl_0_11` - `gcc49` and `cloog_0_18_0` depend on this
* `isl_0_12` - no dependents in nixpkgs
* `isl_0_14` - `cloog`, `gcc48`, `gcc5`, `gcc6`, and `llvmPackages_35` depend on this
* `isl_0_15` - no dependents in nixpkgs
* `isl_0_17` - `gccCrossStageStatic`, `gcc7`, `gcc8`, and `gcc-snapshot` depend on this. additionally the canonical `isl` currently points to this
* `isl_0_20` - from this PR. corresponds to the latest release of the library.

Questions of which I am unsure:
- Should the versions of the library with no dependents (i.e. `isl_0_12` and `isl_0_15`) be removed? or should we keep them around, in case packages that currently depend on earlier versions (e.g. `gcc49`, which depends on `isl_0_11`) can and should be upgraded to a slightly newer version of the library (e.g. `isl_0_12`) in the future?
- With packages as important as `gcc` depending on `isl`, is it appropriate to change `isl` to point to this latest version, `isl_0_20`?

See previous/related discussion here: https://github.com/NixOS/nixpkgs/pull/21066. As for testing this, I have been using this derivation in a project that successfully links against the library.

Please let me know how I can help from here.

Thanks!
Brian

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50642
base-commit: 3ae0407d3c9dbb7cdf049b69ebb32e62c39357e7
