From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where is latexmk?
Date: Sun, 07 Aug 2016 00:56:59 +0000
Message-ID: <17550.c238056831@nixpkgs.nixlore.dev>
In-Reply-To: <17550@nixpkgs.nixlore.dev>
References: <17550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17550#issuecomment-238056831
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may have been one of my problems: the derivation fails to build if `scheme-basic` is omitted. I left it out because scheme didn't sound relevant to my build.

```
> nix-build -E 'with import ./. {}; texlive.combine { inherit (texlive) latexmk; }'
these derivations will be built:
  /nix/store/73zry2hji0vd85kpc7qz3nmpq4rrja16-texlive-combined-2015.drv
building path(s) ‘/nix/store/dli7dcv469jm819dv5rrqvzlmbdbkpgl-texlive-combined-2015’
created 2 symlinks in user environment
/nix/store/62h3c4d6rdnlxichixqg8h9jxi8nhxk0-stdenv/setup: line 841: cd: ./share/texmf/web2c/: No such file or directory
builder for ‘/nix/store/73zry2hji0vd85kpc7qz3nmpq4rrja16-texlive-combined-2015.drv’ failed with exit code 1
error: build of ‘/nix/store/73zry2hji0vd85kpc7qz3nmpq4rrja16-texlive-combined-2015.drv’ failed
```
