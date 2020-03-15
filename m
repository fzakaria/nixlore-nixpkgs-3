From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/3]_ocamlPackages.graphics:_init_at_5.1.0_for_OCaml_?= =?utf-8?q?=E2=89=A5_4.09_&_refactor_buildDune2Package?=
Date: Sun, 15 Mar 2020 17:34:59 +0000
Message-ID: <82670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82670
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The initial motivation was to fix `parmap` with OCaml 4.09. At version 1.1, `parmap` depends on `graphics` which is shipped with OCaml < 4.09; when distributed as a separate library, it is built by dune 2 and seems to impose to dependent libraries to use dune 2 as well. This is why I wanted an easy way to select the version of dune.

FTR, here is a possible way to fix `parmap` after this PR:

~~~
--- a/pkgs/development/ocaml-modules/parmap/default.nix
+++ b/pkgs/development/ocaml-modules/parmap/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildDunePackage, fetchzip }:
+{ lib, buildDunePackage, fetchzip, dune-configurator, graphics }:

 buildDunePackage rec {
   pname = "parmap";
@@ -9,6 +9,10 @@ buildDunePackage rec {
     sha256 = "13ahqaga1palf0s0dll512cl7k43sllmwvw6r03y70kfmky1j114";
   };

+  useDune2 = graphics != null;
+
+  buildInputs = [ graphics ] ++ lib.optional useDune2 dune-configurator;
+
~~~

Updating `parmap` (as done in #82585) is a much simpler way to solve this particular issue.

Nonetheless, I think that getting rid of `buildDune2Package` is a good idea.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82670
base-commit: 80a3dbcdd28033a5f7581b8180add7598372b687
