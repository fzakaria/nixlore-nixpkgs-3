From: "tomjridge" <tomjridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocaml packaging seems broken e.g. ocsigen
Date: Wed, 09 Sep 2015 13:12:16 +0000
Message-ID: <9749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9749
X-GitHub-Login: tomjridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-env -i ocsigenserver # should install executable 
ocsigenserver

Fatal error: cannot load shared library dllssl_threads_stubs
Reason: libcrypto.so.1.0.0: cannot open shared object file: No such file or directory
```
Somehow the .so from openssl package should be made available. Also, when using nix-shell with the following default.nix:
```
let
    pkgs = import <nixpkgs> {};
    stdenv = pkgs.stdenv;
    eliom = pkgs.ocamlPackages.eliom;
    ocaml = pkgs.ocaml;
    findlib = pkgs.ocamlPackages.findlib;
    ocsigen_server = pkgs.ocamlPackages.ocsigen_server;
    op = pkgs.ocamlPackages;
    ocsigen_deriving     = op.ocsigen_deriving;
    js_of_ocaml          = op.js_of_ocaml      ;
    ocaml_react          = op.ocaml_react      ;
    ocaml_lwt            = op.ocaml_lwt        ;
    calendar             = op.calendar         ;
    cryptokit            = op.cryptokit        ;
    tyxml                = op.tyxml            ;
    ipaddr               = op.ipaddr           ;
    ocamlnet             = op.ocamlnet         ;
    ocaml_ssl            = op.ocaml_ssl        ;
    ocaml_pcre           = op.ocaml_pcre       ;
    ocaml_optcomp        = op.ocaml_optcomp    ;
    reactivedata         = op.reactivedata     ;
    openssl         = pkgs.openssl     ;
in stdenv.mkDerivation {
    name = "env";

    buildInputs = [ ocaml eliom findlib ocsigen_server  ocsigen_deriving js_of_ocaml ocaml_react ocaml_lwt calendar cryptokit tyxml ipaddr ocamlne\
t ocaml_ssl ocaml_pcre ocaml_optcomp reactivedata  openssl ];   
}
```
I get errors such as
```
Fatal error: cannot load shared library dlllwt-unix_stubs
Reason: dlllwt-unix_stubs.so: cannot open shared object file: No such file or directory
```
when trying to compile other ocaml code. This presumably happens because LD isn't picking up directories like /nix/store/qmw8i4vdm20pnbx28xg29cknnv1w6cjm-ocaml-lwt-2.4.6/lib/ocaml/4.01.0/site-lib/lwt/

(ocamlfind does know about these paths, but plain LD desn't)

This thread:

http://lists.science.uu.nl/pipermail/nix-dev/2015-April/016917.html

seems relevant, but grepping CAML_LD_LIBRARY_PATH in nixpkgs didn't show many hits (with the exception of utop). What is the best way to fix these issues?

(If this sounds incomprehensible, I can explain more fully)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9749
