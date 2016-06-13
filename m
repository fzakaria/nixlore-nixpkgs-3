From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexLive: xindy is not available
Date: Mon, 13 Jun 2016 15:57:40 +0000
Message-ID: <16207.c225625304@nixpkgs.nixlore.dev>
In-Reply-To: <16207@nixpkgs.nixlore.dev>
References: <16207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16207#issuecomment-225625304
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Many thanks for your really fast work!

`xindy --help` works here too, but when I am running it for real work I am getting this message:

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
xindy  -L greek -C utf8 -I xindy -M "thesis" -t "thesis.glg" -o "thesis.gls" "thesis.glo"
xindy: Cannot locate /nix/store/ajjk5c0hy5j8snmba3bvrpb4jp56i61k-texlive-xindy.bin-2015/lib/xindy/xindy.mem at /nix/store/ajjk5c0hy5j8snmba3bvrpb4jp56i61k-texlive-xindy.bin-2015/bin/xindy line 519.

***Call to xindy failed***

Check 'thesis.glg' for details
Rule 'cusdep glo gls thesis', function 'run_makeglossaries'
   failed with return code = 6400
Latexmk: Errors, so I did not complete making targets
Collected error summary (may duplicate other messages):
  cusdep glo gls thesis: Command for 'cusdep glo gls thesis' gave return code 6400
Latexmk: Use the -f option to force complete processing,
 unless error was exceeding maximum runs of latex/pdflatex.
```

P.S. (out of topic): Pardon for my ignorance, is there a fast way to get this commit of yours directly in my repo? I had to copy-paste it.
