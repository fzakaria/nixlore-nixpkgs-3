From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: allow dependencies for python scripts
Date: Mon, 18 Feb 2019 22:17:50 +0000
Message-ID: <55933.c464901821@nixpkgs.nixlore.dev>
In-Reply-To: <55933@nixpkgs.nixlore.dev>
References: <55933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55933#issuecomment-464901821
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I have tried your suggestion to provide the complete `pygmentex` package, with binary, style file, and demo.

For that purpose I changed the `pygmentex` nix expression to the following:

``` nix
{ stdenv, fetchFromBitbucket, python2Packages }:

python2Packages.buildPythonApplication rec {
  pname = "pygmentex";
  version = "0.8";
  tlType = "run";

  src = fetchFromBitbucket {
    owner = "romildo";
    repo = pname;
    rev = version;
    sha256 = "07dnv7hgppy15bda2kcbrlvfqzl6lhza80klc7133dwg8q92hm6m";
  };

  pythonPath = with python2Packages; [ pygments chardet ];

  dontBuild = true;

  doCheck = false;

  installPhase = ''
    mkdir -p $out/bin
    cp -a pygmentex.py $out/bin

    mkdir -p $out/tex/latex/pygmentex
    cp -a pygmentex.sty $out/tex/latex/pygmentex

    mkdir -p $out/doc/latex/pygmentex
    cp -a README demo.* blueshade.png Factorial.java $out/doc/latex/pygmentex
  '';

  meta = with stdenv.lib; {
    homepage = https://www.ctan.org/pkg/pygmentex;
    description = "Auxiliary tool for typesetting code listings in LaTeX documents using Pygments";
    longDescription = ''
      PygmenTeX is a Python-based LaTeX package that can be used for
      typesetting code listings in a LaTeX document using Pygments.

      Pygments is a generic syntax highlighter for general use in all kinds of
      software such as forum systems, wikis or other applications that need to
      prettify source code.

      This package installs just the script needed to process code listings
      snippets extracted from the a LaTeX document by the pygmentex LaTeX
      package. In order to use it effectivelly the texlive package pygmentex
      also has to be installed. This can be done by adding pygmentex to
      texlive.combine.
    '';
    license = licenses.lppl13c;
    platforms = platforms.unix;
    maintainers = with maintainers; [ romildo ];
  };
}
```

To test I used `nix-shell`:

```
$ nix-shell -p pygmentex 'with import ./. {}; (texlive.combine {pygmentex = {pkgs = [pygmentex];}; inherit (texlive) scheme-small mdframed needspace tcolorbox environ trimspaces efbox lipsum cm-super;})' --pure

$ cd /var/tmp/pygmentex/
$ rm pygmentex.sty pygmentex.py
$ pdflatex demo
$ pygmentex.py demo.snippets
$ pdflatex demo
```

It works.

Some downsides:
- `pygmentex` has to be mentioned twice: to obtain access to the binary, and to make the style file visible to texlive programs; this last one is not too elegant
- the `pygmentex` package is not the one provided with texlive

I think I still would prefer the solution presented by this PR, which wraps the python script setting `$PYTHONPATH` to include the locations where the needed dependencies can be found. `$PYTHONPATH` belongs to the specification of Python and is supported. It makes things simple for users in this case.
