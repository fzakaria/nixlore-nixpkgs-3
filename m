From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adding new package: pyre-check (untested)
Date: Sun, 01 Jul 2018 10:45:05 +0000
Message-ID: <40809.c401598677@nixpkgs.nixlore.dev>
In-Reply-To: <40809@nixpkgs.nixlore.dev>
References: <40809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40809#issuecomment-401598677
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your PR!

Unfortunately this PR won't work in this form. I started packaging pyre and it needs ppxlib which in turn requires updating the jane-street ocaml libraries in nixpkgs to 0.11.

Once the ocaml updates are in something like the following would do the job (still has too many dependencies):
```nix
{ stdenv, fetchFromGitHub, ocamlPackages, makeWrapper, writeScript }:
let
vsc = writeScript "vv" ''
# Add version information to the file.
cat > "./version.ml" <<EOF
let build_info () =
  "nixpkgs-master"
let version () =
  "nixpkgs-master"
EOF
'';
in stdenv.mkDerivation rec {
  name = "pyre-${version}";
  version = "master";

  src = fetchFromGitHub {
    owner = "facebook";
    repo = "pyre-check";
    rev = "master";
    sha256 = "1a0ylg076n4kybi3ra1cbnrm6vg1k1zs29g9hmyfygzf0blqfrcp";
  };

  nativeBuildInputs = [ makeWrapper ];

  buildInputs = with ocamlPackages; [
    ocaml findlib batteries menhir stdint
    zarith camlp4 yojson pprint core sedlex  ppx_jane ppx_sexp_conv ppx_tools ppx_let ppx_core ppx_driver
    ulex ocaml-migrate-parsetree process ppx_deriving ppx_deriving_yojson ocamlbuild
  ];

  buildPhase = ''
    sed "s/%VERSION%/0.7.0/" Makefile.template > Makefile
    export HOME=.
    mkdir $out
    # the shipped generate-version-number needs git and hg.
    cp ${vsc} ./scripts/generate-version-number.sh
    export OCAMLFIND_DESTDIR=$out
    make release
  '';

  makeFlags = [ "PREFIX=$(out)" ];
}
```
