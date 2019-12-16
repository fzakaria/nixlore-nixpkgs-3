From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: provide a working pygmentex executable
Date: Mon, 16 Dec 2019 12:46:50 +0000
Message-ID: <75730.c566046388@nixpkgs.nixlore.dev>
In-Reply-To: <75730@nixpkgs.nixlore.dev>
References: <75730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75730#issuecomment-566046388
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with:
```
$ nix-shell -p 'with import /alt/nixpkgs {}; (texlive.combine {inherit (texlive) scheme-basic pygmentex mdframed needspace tcolorbox environ trimspaces fancyvrb lm ec caption xcolor l3packages pgf etoolbox efbox;})' --pure --run 'pdflatex test && pygmentex test.snippets && pdflatex test'
```
`test.tex`:
``` tex
\documentclass[a5paper]{article}

\usepackage[utf8]{inputenc}
\usepackage[T1]{fontenc}
\usepackage{lmodern}
\usepackage{pygmentex}

\begin{document}

\section{C Programming}

This is my first C program:

\begin{pygmented}[lang=c]
#include <stdio.h>

int main(void) {
  printf("Hello, world!\n");
  return 0;
}
\end{pygmented}

\end{document}
```
Result: `test.pdf`
![Screenshot_2019-12-16_09-44-38](https://user-images.githubusercontent.com/1217934/70907867-b81cf280-1fe8-11ea-808d-3ae15e9366a7.png)
