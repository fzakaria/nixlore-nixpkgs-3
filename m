From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexLive: xindy is not available
Date: Mon, 13 Jun 2016 20:51:07 +0000
Message-ID: <16207.c225704457@nixpkgs.nixlore.dev>
In-Reply-To: <16207@nixpkgs.nixlore.dev>
References: <16207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16207#issuecomment-225704457
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the github tip!

Here's what I'm getting now:

```
% latexmk thesis.tex
Latexmk: This is Latexmk, John Collins, 5 February 2015, version: 4.43a.
Latexmk: applying rule 'cusdep glo gls thesis'...
Rule 'cusdep glo gls thesis': File changes, etc:
   Non-existent destination files:
      'thesis.gls'
------------
Run number 1 of rule 'cusdep glo gls thesis'
------------
For rule 'cusdep glo gls thesis', running '&do_cusdep( run_makeglossaries )' ...
makeglossaries version 2.18 (2016-01-24)
added glossary type 'main' (glg,gls,glo)
added glossary type 'acronym' (alg,acr,acn)
xindy  -L greek -C utf8 -I xindy -M "thesis" -t "thesis.alg" -o "thesis.acr" "thesis.acn"
xindy: Could not execute xindy kernel: No such file or directory

***Call to xindy failed***

Check 'thesis.alg' for details
Rule 'cusdep glo gls thesis', function 'run_makeglossaries'
   failed with return code = 6400
Latexmk: Errors, so I did not complete making targets
Collected error summary (may duplicate other messages):
  cusdep glo gls thesis: Command for 'cusdep glo gls thesis' gave return code 6400
Latexmk: Use the -f option to force complete processing,
 unless error was exceeding maximum runs of latex/pdflatex.
```
