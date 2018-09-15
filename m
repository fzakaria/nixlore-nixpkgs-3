From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mlgmpidl: 1.2.6 -> 1.2.7
Date: Sat, 15 Sep 2018 11:11:46 +0000
Message-ID: <46640.c421553419@nixpkgs.nixlore.dev>
In-Reply-To: <46640@nixpkgs.nixlore.dev>
References: <46640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46640#issuecomment-421553419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46640&attempt_id=e0566550-df88-4b60-9220-6aa07e667849)

Attempted: ocamlPackages.mlgmpidl

Partial log (click to expand)
```
ocamlfind ocamlopt -package "bigarray" -annot -inline 20 -c mpfrf.ml
ocamlfind ocamlopt -package "bigarray" -annot -inline 20 -a -o gmp.cmxa mpz.cmx mpq.cmx mpf.cmx mpfr.cmx gmp_random.cmx mpzf.cmx mpqf.cmx mpfrf.cmx \
-cclib -lgmp_caml -ccopt -L/nix/store/72028dlf77c6id31xf365krrfxdyyczn-ocaml4.06.1-mlgmpidl-1.2.7/lib/ocaml/4.06.1/site-lib//stublibs -ccopt -L/nix/store/72028dlf77c6id31xf365krrfxdyyczn-ocaml4.06.1-mlgmpidl-1.2.7/lib/ocaml/4.06.1/site-lib//gmp -ccopt "-I/nix/store/lcxmk641jv3vsgdv4hrypb0v7clzhq39-gmp-6.1.2-dev/lib -I/nix/store/qr0s0kifm777r9z9akl2fy7ksvi0v98n-mpfr-4.0.1-dev/lib -L/nix/store/qzsja41zxyp12x4w03djq3k3rhq8qzww-ocaml-4.06.1 -L/nix/store/qzsja41zxyp12x4w03djq3k3rhq8qzww-ocaml-4.06.1/stublibs -L -lmpfr -lgmp -lcamlidl" -ccopt -L/nix/store/qzsja41zxyp12x4w03djq3k3rhq8qzww-ocaml-4.06.1 -ccopt -L -ccopt -L/nix/store/lcxmk641jv3vsgdv4hrypb0v7clzhq39-gmp-6.1.2-dev/lib -ccopt -L/nix/store/qr0s0kifm777r9z9akl2fy7ksvi0v98n-mpfr-4.0.1-dev/lib  -cclib -lmpfr -cclib -lgmp -cclib -lcamlidl
ocamlfind ocamlopt -package "bigarray" -annot -inline 20 -linkall -shared -o gmp.cmxs -I . gmp.cmxa
ocamlfind ocamlopt -package "bigarray" -p -annot -inline 20  -c -o mpz.p.cmx mpz.ml
Profiling with "gprof" is not supported on this platform.
make: *** [Makefile:276: mpz.p.cmx] Error 2
rm gmp_caml.o mpz_caml.o mpf_caml.o mpq_caml.o gmp_random_caml.o mpfr_caml.o
builder for '/nix/store/cb9dci70337183aaaibgz83lpmyk17gr-ocaml4.06.1-mlgmpidl-1.2.7.drv' failed with exit code 2
error: build of '/nix/store/cb9dci70337183aaaibgz83lpmyk17gr-ocaml4.06.1-mlgmpidl-1.2.7.drv' failed
```
