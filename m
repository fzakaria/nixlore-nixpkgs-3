From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: eqexam missing in scheme-full
Date: Wed, 18 Jan 2017 20:05:11 +0000
Message-ID: <21334.c273585763@nixpkgs.nixlore.dev>
In-Reply-To: <21334@nixpkgs.nixlore.dev>
References: <21334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21334#issuecomment-273585763
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the help of @vcunat and @Mic92 I was able to install the package manually.
This is simplified *shell.nix* that I use to work on related documents:
```nix
let 
  nixpkgs = import <nixpkgs> {};
  pkgsSrc = nixpkgs.pkgs.fetchFromGitHub {
    owner = "nixos";
    repo = "nixpkgs-channels";
    rev = "adfcc2d9531e78bf6a9e3b56e2f4fc873cb3d87b";
    sha256 = "101mh6gb9wlx0lq5pw2m0n1fi3h2pag3ndg184rrqzvn9ynp28iw";
  };
  pkgs = import pkgsSrc {};

  eqexam.pkgs = [
    (pkgs.stdenv.mkDerivation rec {
      version = "2012-05-17";
      pname = "eqexam";
      name = "${pname}-${version}";
      tlType = "run";

      src = pkgs.fetchurl {
        url = "http://www.math.uakron.edu/~dpstory/eqexam/eqexam_pack.zip";
        sha256 = "0g4w9ma6cr277li5b8dps9fm9jkjlwzwjc6ix01mw4kva4h5fdrj";
      };

      buildInputs = [ pkgs.unzip pkgs.texlive.combined.scheme-basic ];

      buildPhase = "
        latex eqexam.ins
      ";

      installPhase = "
        mkdir -p $out/tex/latex/eqexam
        cp -va *.sty *.cfg *.def $out/tex/latex/eqexam
        mkdir -p $out/doc/latex/eqexam
        cp -va doc/* $out/doc/latex/eqexam
      ";

      meta = {
        branch = "3";
        platforms = pkgs.stdenv.lib.platforms.unix;
      };
    })
  ];

  mytexlive =  (pkgs.texlive.combine {
    inherit (pkgs.texlive) scheme-basic;
    inherit eqexam;
  });

in pkgs.stdenv.mkDerivation {
  name = "texlive-combined-custom";
  buildInputs = [ 
    mytexlive
    pkgs.zathura
  ]; 
}
```
