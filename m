From: "ghasshee" <ghasshee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opam does not work
Date: Sat, 14 Jul 2018 06:15:15 +0000
Message-ID: <43512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43512
X-GitHub-Login: ghasshee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried to build opam environment.
When I type;
`opam install labltk`, it fails:

default.nix
```
with import <nixpkgs> {};
stdenv.mkDerivation rec {
    name = "ocamlProject";
    src = null;
    buildInputs = with ocamlPackages;
    [   
        gnumake
        cmake
        makeWrapper
        gnum4
        pkgconfig
        tk
        tcl
        ocaml
        opam
        camlp4
        core
        core_extended
        findlib
        utop 
        ];
    }
```
then I typed:
```
➜  ocaml nix-shell                                                                                                                      ~/ocaml

[nix-shell:~/ocaml]$ opam install labltk
The following actions will be performed:
  ∗  install labltk 8.06.2
The following variables are set in your environment, it is advised to unset them for OPAM to work correctly.
 - OCAMLFIND_DESTDIR
Do you want to continue ? [Y/n] Y

=-=- Gathering sources =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
[labltk] Archive in cache

=-=- Processing actions -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
[ERROR] The compilation of labltk failed at "make install".
Processing  1/1: [labltk: ocamlfind remove]
#=== ERROR while installing labltk.8.06.2 =====================================#
# opam-version 1.2.2
# os           unix
# command      make install
# path         /home/ghasshee/.opam/system/build/labltk.8.06.2
# compiler     system (4.04.2)
# exit-code    2
# env-file     /home/ghasshee/.opam/system/build/labltk.8.06.2/labltk-15830-c61e7b.env
# stdout-file  /home/ghasshee/.opam/system/build/labltk.8.06.2/labltk-15830-c61e7b.out
# stderr-file  /home/ghasshee/.opam/system/build/labltk.8.06.2/labltk-15830-c61e7b.err
### stdout ###
# cd support; make install
# make[1]: Entering directory '/home/ghasshee/.opam/system/build/labltk.8.06.2/support'
# ocamlfind install labltk META fileevent.mli protocol.mli textvariable.mli timer.mli rawwidget.mli widget.mli fileevent.cmi protocol.cmi textvariable.cmi timer.cmi rawwidget.cmi widget.cmi tkthread.mli tkthread.cmi tkthread.cmo liblabltk.a \
#   -optional dlllabltk.so
# make[1]: Leaving directory '/home/ghasshee/.opam/system/build/labltk.8.06.2/support'
### stderr ###
# ocamlfind: Bad configuration: Cannot mkdir /nix/store/wyb5w4pa9inwvh80bcm5sgd4k0i4bax9-ocamlProject/lib/ocaml/4.04.2/site-lib/labltk because a path component does not exist or is not a directory
# make[1]: *** [Makefile:46: install] Error 2
# make: *** [Makefile:70: install] Error 2



=-=- Error report -=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
The following actions failed
  ∗  install labltk 8.06.2
No changes have been performed

=-=- labltk.8.06.2 troubleshooting =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
=> This package requires Tcl/Tk with its development packages installed on your system

[nix-shell:~/ocaml]$ 
```
### Steps to reproduce

## Technical details
```
[nix-shell:~/ocaml]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.53, NixOS, 18.03.132821.56fad146a12 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43512
