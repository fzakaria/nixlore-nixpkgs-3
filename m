From: "urkud" <urkud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texLive: xelatex should depend on lmodern fonts
Date: Wed, 26 Sep 2018 02:20:32 +0000
Message-ID: <4324.c424562407@nixpkgs.nixlore.dev>
In-Reply-To: <4324@nixpkgs.nixlore.dev>
References: <4324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4324#issuecomment-424562407
X-GitHub-Login: urkud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following test works with the current `nixpkgs`:

```nix
{stdenv, texlive, writeText}:

let
test = 
{
name = "polyglossia-minimal";
pkgs = tl: { inherit (tl) polyglossia scheme-basic xetex;};
file = ''
\documentclass{article}
\usepackage{polyglossia}
\setmainlanguage{english}
\begin{document}
test
\end{document}
'';
};
in stdenv.mkDerivation rec {
name = "texlive-test-${test.name}";
src = writeText "test.tex" test.file;
buildInputs = [ (texlive.combine (test.pkgs texlive))];
unpackPhase = "cp ${src} test.tex";
buildPhase = "xelatex test";
installPhase = ''
mkdir -v $out
cp -v test.pdf $out/
'';
}
```
I propose to close this bug.
