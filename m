From: "phanimahesh" <phanimahesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not install texlive-full from nixpkgs
Date: Wed, 13 Jul 2016 07:00:05 +0000
Message-ID: <16876.c232272766@nixpkgs.nixlore.dev>
In-Reply-To: <16876@nixpkgs.nixlore.dev>
References: <16876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16876#issuecomment-232272766
X-GitHub-Login: phanimahesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`texlive.combined.scheme-full` is also bad. I tried compiling something and one of the included styles is incompatible with the version of dependency being used.

```
/nix/store/pf34hrcyfdql0spfsmlzvh1n1ahg0hiz-texlive-siunitx-2.6e/tex/latex/siunitx/siunitx.sty
```

on line 16 has `\RequirePackage{expl3}[2015/09/11]`, and the bundled `expl3` is older.

```
LaTeX Warning: You have requested, on input line 16, version
               `2015/09/11' of package expl3,
               but only version
               `2015/03/01 v5547 L3 programming layer (loader) '
               is available.
```

Switched to an install out of nix for now.
