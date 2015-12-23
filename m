From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive add custom .sty file
Date: Wed, 23 Dec 2015 08:27:54 +0000
Message-ID: <11893.c166832830@nixpkgs.nixlore.dev>
In-Reply-To: <11893@nixpkgs.nixlore.dev>
References: <11893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11893#issuecomment-166832830
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the following worked for me:

```
simple-package = stdenv.mkDerivation rec {
  name = "name";
  inherit src;
  installPhase = ''
    mkdir -p $out/tex/latex
    cp custom.sty $out/tex/latex
  '';
  pname = name;
  tlType = "run";
};
tex = texlive.combine {
  inherit (texlive) scheme-small ...;
  simple-package = {
    pkgs = [ simple-package ];
  };
};
```

Is this, how it's supposed to be used? What should I set `pname` and `tlType` to?

I added the `texlive.bin.core` in the previous workaround because this added the [setup hook](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/tex/texlive-new/setup-hook.sh). Although `texlive.combine` does include `texlive.bin.core`, this setup hook isn't added automatically. Is this a bug?
