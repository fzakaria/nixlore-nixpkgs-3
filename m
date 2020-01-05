From: "raisedbyfinches" <raisedbyfinches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build Arpack in Julia
Date: Sun, 05 Jan 2020 20:52:14 +0000
Message-ID: <70536.c570946520@nixpkgs.nixlore.dev>
In-Reply-To: <70536@nixpkgs.nixlore.dev>
References: <70536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70536#issuecomment-570946520
X-GitHub-Login: raisedbyfinches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbenst yes, it even worked with julia (not just julia_11) and I'm now happily using gadfly. I did notice that after the nix-build `type julia` still was odd so the steps I went through were the following:

1. created `default.nix` with the content posted below
2. run `nix-build` in the directory it was created in
3. run `/nix/store/*julia-env/bin/julia`
4. `]add Gadfly`
5. `using Gadfly` (make sure everything is all compiled and nice)

After this I did not need to use `julia-env` which was in /nix/store/ but ofc should I want to change minor version of julia at some point I would need to use it again to recompile Arpack.jl

default.nix
```nix
with import <nixpkgs> { };

let
  extraLibs = [
    arpack
    gfortran.cc
    (pkgs.runCommand "openblas64_" { } ''
      mkdir -p "$out"/lib/
      ln -s ${openblasCompat}/lib/libopenblas.so "$out"/lib/libopenblas64_.so.0
    '')
  ];
in stdenv.mkDerivation rec {
  name = "julia-env";
  version = julia.version;
  nativeBuildInputs = [ makeWrapper cacert git pkgconfig which ];
  buildInputs = [ julia_11 ] ++ extraLibs;
  phases = "installPhase";
  installPhase = ''
    export LD_LIBRARY_PATH=${lib.makeLibraryPath extraLibs}
    makeWrapper ${julia}/bin/julia $out/bin/julia \
        --prefix LD_LIBRARY_PATH : "$LD_LIBRARY_PATH" \
        --set JULIA_PKGDIR $JULIA_PKGDIR
  '';
}
```
I'm certain this is not the idiomatic nix way to do it but all I needed was a compiled Arpack and then everything else is suitable within my standard julia install.
