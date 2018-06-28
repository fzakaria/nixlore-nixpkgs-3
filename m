From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Need help packaging ppxlib
Date: Thu, 28 Jun 2018 18:35:34 +0000
Message-ID: <42738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42738
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey everyone involved with OCaml packaging.

I am trying to build a project that needs a ppx_driver version >= 0.10.1 because of some bug in 0.10.0.
I noticed that there is even a 0.11.0 version available, and have tried jumping to it, but the building phase failed saying that it cannot find ppxlib:

```
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash
jbuilder build @install
File "src/jbuild", line 4, characters 14-20:
Error: Library "ppxlib" not found.
Hint: try: jbuilder external-lib-deps --missing @install
```

I'm not very familiar with the OCaml ecosystem, but I tried and package `ppxlib`, like so:

```
{ stdenv, fetchFromGitHub, ocaml, findlib, ocamlbuild, jbuilder, result, ocaml-migrate-parsetree }:

if !stdenv.lib.versionAtLeast ocaml.version "4.04"
then throw "ppxlib is not available for OCaml ${ocaml.version}"
else

stdenv.mkDerivation rec {
  name = "ocaml${ocaml.version}-ppxlib-${version}";
  version = "0.3.0";

  src = fetchFromGitHub {
    owner = "ocaml-ppx";
    repo = "ppxlib";
    rev = version;
    sha256 = "1c7kvca67qpyr4hiy492yik5x31lmkhyhy5wpl0l0fbx7fr7l624";
  };

  buildInputs = [ ocaml findlib ocamlbuild jbuilder ];
  propagatedBuildInputs = [ ocaml-migrate-parsetree result ];

  installPhase = ''
    for p in *.install
    do
      ${jbuilder.installPhase} $p
    done
  '';

  meta = with stdenv.lib; {
    homepage = https://github.com/ocaml-ppx/ppxlib;
    description = "Base library and tools for ppx rewriters";
    license = licenses.mit;
    maintainers = [  ];
  };
}
```

(not sure about that 4.04 bound on OCaml, but I was being slightly conservative)

Anyway, while this derivation builds to success, derivations that I make depend on still fail with the same error about the library ppxlib not being found.

Is there an ongoing effort to update those libraries? If anyone has input on this, it'd be much appreciated!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42738
