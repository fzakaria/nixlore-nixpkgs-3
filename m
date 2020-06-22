From: "kidmose" <kidmose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive-new: mktextfm: mf command not found
Date: Mon, 22 Jun 2020 12:19:39 +0000
Message-ID: <17717.c647481460@nixpkgs.nixlore.dev>
In-Reply-To: <17717@nixpkgs.nixlore.dev>
References: <17717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17717#issuecomment-647481460
X-GitHub-Login: kidmose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered this error with `\usepackage[clock]{ifsym}`:

```
\documentclass{article}
\usepackage[clock]{ifsym}
\begin{document}
\VarClock
\end{document}
```

I can confirm that the problem was solved for my by adding the `metafont` line below:
```  
environment.systemPackages = with pkgs; [
    # LaTeX stuff
    (texlive.combine {inherit (texlive) scheme-minimal
      collection-langeuropean # danish in babel
      collection-langenglish
      collection-publishers # elsarticle.sty
      collection-fontsextra # dsfont.sty
      collection-fontsrecommended # scalable fonts
      collection-latex
      collection-latexrecommended
      collection-latexextra # fixme.sty
      metafont # mf command line util for fonts (latex package ifsym)    
                      ;})
  ];
```
