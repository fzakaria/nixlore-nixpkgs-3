From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: attempting to install ocamlbuild via opam fails
Date: Sun, 15 Jul 2018 00:01:00 +0000
Message-ID: <43545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43545
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running `opam install ocamlbuild` via opam installed via nixpkgs results in:

```
The following actions will be performed:
  ∗  install ocamlbuild 0.12.0
=-=- Gathering sources =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
[ocamlbuild] Archive in cache
=-=- Processing actions -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
[ERROR] The compilation of ocamlbuild failed at "make check-if-preinstalled all opam-install".
#=== ERROR while installing ocamlbuild.0.12.0 =================================#
# opam-version 1.2.2
# os           unix
# command      make check-if-preinstalled all opam-install
# path         /home/delta/.opam/4.07.0/build/ocamlbuild.0.12.0
# compiler     4.07.0
# exit-code    2
# env-file     /home/delta/.opam/4.07.0/build/ocamlbuild.0.12.0/ocamlbuild-19474-d2c37b.env
# stdout-file  /home/delta/.opam/4.07.0/build/ocamlbuild.0.12.0/ocamlbuild-19474-d2c37b.out
# stderr-file  /home/delta/.opam/4.07.0/build/ocamlbuild.0.12.0/ocamlbuild-19474-d2c37b.err
### stdout ###
# [...]
# ocamlopt.opt -for-pack Ocamlbuild_pack -w L -w R -w Z -I src -I +unix -safe-string -bin-annot -c src/ocaml_dependencies.ml
# ocamlopt.opt -for-pack Ocamlbuild_pack -w L -w R -w Z -I src -I +unix -safe-string -bin-annot -c src/ocaml_compiler.ml
# ocamlopt.opt -for-pack Ocamlbuild_pack -w L -w R -w Z -I src -I +unix -safe-string -bin-annot -c src/ocaml_tools.ml
# ocamlopt.opt -for-pack Ocamlbuild_pack -w L -w R -w Z -I src -I +unix -safe-string -bin-annot -c src/ocaml_specific.ml
# ocamlopt.opt -for-pack Ocamlbuild_pack -w L -w R -w Z -I src -I +unix -safe-string -bin-annot -c src/exit_codes.ml
# ocamlopt.opt -for-pack Ocamlbuild_pack -w L -w R -w Z -I src -I +unix -safe-string -bin-annot -c src/plugin.ml
# ocamlopt.opt -for-pack Ocamlbuild_pack -w L -w R -w Z -I src -I +unix -safe-string -bin-annot -c src/hooks.ml
# ocamlopt.opt -for-pack Ocamlbuild_pack -w L -w R -w Z -I src -I +unix -safe-string -bin-annot -c src/main.ml
# mkdir -p tmp
# ocamlopt.opt -pack src/const.cmx src/loc.cmx src/discard_printf.cmx src/signatures.cmi src/my_std.cmx src/my_unix.cmx src/tags.cmx src/display.cmx src/log.cmx src/shell.cmx src/bool.cmx src/glob_ast.cmx src/glob_lexer.cmx src/glob.cmx src/lexers.cmx src/param_tags.cmx src/command.cmx src/ocamlbuild_config.cmx src/ocamlbuild_where.cmx src/slurp.cmx src/options.cmx src/pathname.cmx src/configuration.cmx src/flags.cmx src/hygiene.cmx src/digest_cache.cmx src/resource.cmx src/rule.cmx src/solver.cmx src/report.cmx src/tools.cmx src/fda.cmx src/findlib.cmx src/ocaml_arch.cmx src/ocaml_utils.cmx src/ocaml_dependencies.cmx src/ocaml_compiler.cmx src/ocaml_tools.cmx src/ocaml_specific.cmx src/exit_codes.cmx src/plugin.cmx src/hooks.cmx src/main.cmx -o tmp/ocamlbuild_pack.cmx
### stderr ###
# /nix/store/m1jx7j1inccxm9r0iygwc7il4mbxwz4n-binutils-wrapper-2.28.1/nix-support/add-flags.sh: line 26: role_infixes[@]: unbound variable
# File "tmp/ocamlbuild_pack.cmx", line 1:
# Error: Error during partial linking
# make: *** [Makefile:164: src/ocamlbuild_pack.cmx] Error 2
=-=- Error report -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
The following actions failed
  ∗  install ocamlbuild 0.12.0
No changes have been performed
```

### Steps to reproduce

`opam install ocamlbuild`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.42, NixOS, 18.03.132834.de7ca40ac3b (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03"`
 - channels(delta): `"nixpkgs-18.03.132865.411cc559c05, nixpkgs-unstable-18.09pre146002.d73fac6b102"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43545
