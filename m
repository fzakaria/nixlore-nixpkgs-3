From: "freuk" <freuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ncurses, Opam: linking issues
Date: Tue, 07 Jun 2016 06:53:51 +0000
Message-ID: <16035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16035
X-GitHub-Login: freuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There is a linking error to the ncurses library when installing findlib via opam: "opam install ocamlfind": 
It is not clear to me at the moment whether this is a nix-pkg issue or an opam issue.

$ opam install ocamlfind

```
=-=- Processing actions -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
[ERROR] The compilation of ocamlfind failed at "make all".
Processing  1/1: [ocamlfind: rm]
#=== ERROR while installing ocamlfind.1.6.2 ===================================#
# opam-version 1.2.2
# os           unix
# command      make all
# path         /home/fre/.opam/system/build/ocamlfind.1.6.2
# compiler     system (4.01.0)
# exit-code    2
# env-file     /home/fre/.opam/system/build/ocamlfind.1.6.2/ocamlfind-30446-05296d.env
# stdout-file  /home/fre/.opam/system/build/ocamlfind.1.6.2/ocamlfind-30446-05296d.out
# stderr-file  /home/fre/.opam/system/build/ocamlfind.1.6.2/ocamlfind-30446-05296d.err
### stdout ###
# [...]
# ocamlc -I +compiler-libs -g -c fl_args.ml
# ocamlc -I +compiler-libs -g -c fl_lint.ml
# ocamlc -I +compiler-libs -a -o findlib.cma findlib_config.cmo fl_split.cmo fl_metatoken.cmo fl_meta.cmo fl_metascanner.cmo fl_topo.cmo fl_package_base.cmo findlib.cmo fl_args.cmo fl_lint.cmo
# ocamlc -I +compiler-libs -g -c ocaml_args.ml
# ocamlc -I +compiler-libs -g -c frontend.ml
# ocamlc -I +compiler-libs -custom -o ocamlfind -g findlib.cma unix.cma \
#            ocaml_args.cmo frontend.cmo
# Makefile:47: recipe for target 'ocamlfind' failed
# make[1]: Leaving directory '/home/fre/.opam/system/build/ocamlfind.1.6.2/src/findlib'
# Makefile:13: recipe for target 'all' failed
### stderr ###
# Makefile:175: depend: No such file or directory
# /nix/store/bxzwd8nb1jjdh9fcqpii4x7r4gl2s8qb-binutils-2.26/bin/ld: cannot find -lncurses
# collect2: error: ld returned 1 exit status
# File "_none_", line 1:
# Error: Error while building custom runtime system
# make[1]: *** [ocamlfind] Error 2
# make: *** [all] Error 2
```
### Steps to reproduce

```
nix-env -i ocaml-4.01.0
nix-env -i opam-1.2.2
opam init (let opam modify ~/.ocamlinit and shellrc if necessary)
opam install ocamlfind
```
## Technical details
- System: 16.03.900.87fe38f (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version:"16.03.900.87fe38f"

(full result of nix-env -q:
autocutsel-0.10.0
autossh-1.4e
bashmount-3.2.0
chromium-51.0.2704.63
gcc-wrapper-5.3.0
gnum4-1.4.17
gnumake-4.1
ncurses-5.9
network-manager-applet-1.0.10
nox-0.0.2
ocaml-4.01.0
ocaml-oasis-0.4.5
opam-1.2.2
pkg-config-0.29
poezio-0.9
python3-3.5.1
ranger-1.7.2
rxvt-unicode-9.22-with-perl-with-unicode3-with-plugins
tig-2.1.1
tmux-2.2
unzip-6.0
xkbcomp-1.3.1
xsel-1.2.0
)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16035
