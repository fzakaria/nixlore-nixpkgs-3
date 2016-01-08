From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Found build-fail in new tex infrastructure
Date: Fri, 08 Jan 2016 11:31:26 +0000
Message-ID: <12234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12234
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following `default.nix` file for a `nix-shell` of mine fails because of some script error:
``` nix
{ pkgs ? (import <nixpkgs> {}) }:

let
  env = with pkgs.haskellPackages; [
    pandoc
    pandoc-crossref

    (pkgs.texlive.combine {
      inherit (pkgs.texlive)
        # explicit list pandoc tex dependencies
        amsfonts
        amsmath
        lm
        ifxetex
        ifluatex
        eurosym
        listings
        fancyvrb
        # longtable
        booktabs
        # We do not have graphics
        # graphicx
        # grffile
        hyperref
        ulem
        geometry
        setspace
        # linestretch
        babel
        # lang

        # some optional dependencies of pandoc
        upquote
        microtype
        csquotes

        # Not required as we do not have citations
        # natbib
        # biblatex
        # bibtex
        # biber
      ;
    })

    pkgs.lmodern
  ];
in

pkgs.stdenv.mkDerivation rec {
    name = "env";
    src = ./.;
    version = "0.0.0";

    buildInputs = [ env ];

}

```
The error is:
```
these derivations will be built:
  /nix/store/gkhh21hc2hrypng6wviq394w0i4vc92k-texlive-combined-2015.drv
building path(s) ‘/nix/store/lvldc8z4ykmy8f5n3mwjcz9n8qwxd6lj-texlive-combined-2015’
created 36 symlinks in user environment
/nix/store/7d5l5syxhqx26cd1m8hrj7ld9pmdw5xa-stdenv/setup: line 822: cd: ./share/texmf/web2c/: No such file or directory
builder for ‘/nix/store/gkhh21hc2hrypng6wviq394w0i4vc92k-texlive-combined-2015.drv’ failed with exit code 1
error: build of ‘/nix/store/gkhh21hc2hrypng6wviq394w0i4vc92k-texlive-combined-2015.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12234
