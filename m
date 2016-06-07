From: "freuk" <freuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocaml opam camlp4 findlib issue
Date: Tue, 07 Jun 2016 20:51:34 +0000
Message-ID: <16054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16054
X-GitHub-Login: freuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There is a findlib issue when installing findlib via opam: "opam install type_conv": 
It is not clear to me at the moment whether this is a nix-pkg issue or an opam issue.
anyf ideas?

```
$ opam install type_conv                                                                                                                                                           ~
The following actions will be performed:
  ∗  install type_conv 113.00.02

=-=- Gathering sources =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
[type_conv] Archive in cache

=-=- Processing actions -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
[ERROR] The compilation of type_conv failed at "make".
Processing  1/1: [type_conv: ocamlfind remove]
#=== ERROR while installing type_conv.113.00.02 ===============================#
# opam-version 1.2.2
# os           unix
# command      make
# path         /home/fre/.opam/system/build/type_conv.113.00.02
# compiler     system (4.02.3)
# exit-code    2
# env-file     /home/fre/.opam/system/build/type_conv.113.00.02/type_conv-12028-ffb3fd.env
# stdout-file  /home/fre/.opam/system/build/type_conv.113.00.02/type_conv-12028-ffb3fd.out
# stderr-file  /home/fre/.opam/system/build/type_conv.113.00.02/type_conv-12028-ffb3fd.err
### stdout ###
# ocamlopt.opt -o setup.exe setup.ml || ocamlopt -o setup.exe setup.ml || ocamlc -o setup.exe setup.ml
# rm -f setup.cmx setup.cmi setup.o setup.obj setup.cmo
# ./setup.exe -configure 
### stderr ###
# W: Field 'camlp4o' is not set
# W: Field 'pkg_camlp4_quotations' is not set: When looking for findlib package camlp4.quotations, directory /nix/store/qi7k81b5flwmrl473zwlv9jraj13ka1g-ocaml-4.02.3/lib/ocaml/camlp4 return doesn't exist
# W: Field 'pkg_camlp4_extend' is not set: When looking for findlib package camlp4.extend, directory /nix/store/qi7k81b5flwmrl473zwlv9jraj13ka1g-ocaml-4.02.3/lib/ocaml/camlp4 return doesn't exist
# E: Cannot find external tool 'camlp4o'
# E: Cannot find findlib package camlp4.extend
# E: Cannot find findlib package camlp4.quotations
# E: Failure("3 configuration errors")
# make: *** [Makefile:51: setup.data] Error 1



=-=- Error report -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
The following actions failed
  ∗  install type_conv 113.00.02
No changes have been performed

```
### Steps to reproduce

```
nix-env -i ocaml-4.02.3
nix-env -i opam-1.2.2
opam init (let opam modify ~/.ocamlinit and shellrc if necessary)
opam install type_conv
```
## Technical details
- System 16.09pre84674.fbde3a7 Flounder
- Nix version: nix-env (Nix) 1.11.2

also submitted to the opam issue tracker: https://github.com/ocaml/opam/issues/2579

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16054
