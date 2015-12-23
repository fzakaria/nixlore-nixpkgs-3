From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive add custom .sty file
Date: Wed, 23 Dec 2015 01:53:30 +0000
Message-ID: <11893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11893
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I first tried to add a new package that I could add to `texlive.combine` but couldn't figure out how to do that. So I just did something like the following:

```
simple-package = stdenv.mkDerivation {
  name = "name";
  inherit src;
  installPhase = ''
    mkdir -p $out/share/texmf-nix/tex/latex
    cp custom.sty $out/share/texmf-nix/tex/latex
}
```

But when I want to use it, it doesn't work:

```
generate-some-pdf = stdenv.mkDerivation {
  ...
  buildInputs = [ (texlive.combine {...}) simple-package ];
  ...
};
```

Instead, I have to add `texlive.bin.core` to the `buildInputs` to get the `setupHook` fired and customize `$TEXINPUTS` accordingly:

```
generate-some-pdf = stdenv.mkDerivation {
  ...
  buildInputs = [ (texlive.combine {...}) texlive.bin.core simple-package ];
  ...
};
```

. The priorities of the executables like `pdflatex` seem to be handled right, so this works flawlessly. But is this expected? Am I doing something stupid? Are there better ways to archive this?

@vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11893
