From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Tue, 08 Sep 2015 15:13:31 +0000
Message-ID: <287.c138596517@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-138596517
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some progress on this -- I've added `dehyph-exptl` package (possible dependency of `xetex`?). Now the error is different:

```
(/nix/store/whgnk3fvsf2gbqfkdyj3bm264x5zmjz1-texlive-combined-2015/share/texmf/
tex/generic/hyph-utf8/patterns/tex/hyph-grc.tex))
! I can't find file `ibyhyph.tex'.
\addlanguage ...me =#5 \uselanguage {#1}\input #2 
                                                  \if *#3*\else \input #3 \f...
l.40 \addlanguage{ibycus}{ibyhyph.tex}{}{2}{2}

(Press Enter to retry, or Control-D to exit)
Please type another input file name: x
```

There is a mention of that file at http://www.ctan.org/tex-archive/language/greek/ibycus-babel/, but we don't have it in our corresponding package!

EDIT: My test command is `~/nixpkgs/result/bin/xetex -ini -jobname=xetex -progname=xetex -etex ~/nixpkgs/result/share/texmf/tex/plain/config/xetex.ini`
