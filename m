From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Tue, 08 Sep 2015 13:21:45 +0000
Message-ID: <287.c138557609@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-138557609
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is a combination of bugs. Yet another log output, after https://github.com/vcunat/nixpkgs/commit/aacafeaefbc937a559bb409308f0854969ac6be8:

```
This is XeTeX, Version 3.14159265-2.6-0.99992 (Web2C 2015/NixOS.org) (preloaded format=xetex)
 restricted \write18 enabled.

kpathsea: Running mktexfmt xetex.fmt
mktexfmt: mktexfmt is using the following fmtutil.cnf files (in precedence order):
mktexfmt:   /nix/store/184z43yx4bp8083lyrd9wd66zml14aqv-texlive-combined-2015/share/texmf/web2c/fmtutil.cnf
mktexfmt: mktexfmt is using the following fmtutil.cnf file for writing changes:
mktexfmt:   /home/shlomo/.texlive2014/texmf-config/web2c/fmtutil.cnf
mktexfmt: running `xetex -ini  -jobname=xetex -progname=xetex -etex xetex.ini' ...
This is XeTeX, Version 3.14159265-2.6-0.99992 (Web2C 2015/NixOS.org) (INITEX)
 restricted \write18 enabled.
entering extended mode

(/nix/store/184z43yx4bp8083lyrd9wd66zml14aqv-texlive-combined-2015/share/texmf/
tex/plain/config/xetex.ini

(/nix/store/184z43yx4bp8083lyrd9wd66zml14aqv-texlive-combined-2015/share/texmf/
tex/generic/xetexconfig/unicode-letters.tex loading Unicode properties
and character classes)
(/nix/store/184z43yx4bp8083lyrd9wd66zml14aqv-texlive-combined-2015/share/texmf/
tex/plain/etex/etex.src
(/nix/store/184z43yx4bp8083lyrd9wd66zml14aqv-texlive-combined-2015/share/texmf/
tex/plain/base/plain.tex Preloading the plain format: codes, registers,
parameters, fonts, more fonts, macros, math definitions, output routines,
hyphenation
(/nix/store/184z43yx4bp8083lyrd9wd66zml14aqv-texlive-combined-2015/share/texmf/
tex/generic/hyphen/hyphen.tex [skipping from \patterns to end-of-file...]))
(/nix/store/184z43yx4bp8083lyrd9wd66zml14aqv-texlive-combined-2015/share/texmf/
tex/plain/etex/etexdefs.lib Skipping module "grouptypes";
Loading module "interactionmodes"; Skipping module "nodetypes";
Skipping module "iftypes";)
(/nix/store/184z43yx4bp8083lyrd9wd66zml14aqv-texlive-combined-2015/share/texmf/
tex/generic/config/language.def
(/nix/store/184z43yx4bp8083lyrd9wd66zml14aqv-texlive-combined-2015/share/texmf/
tex/generic/hyphen/hyphen.tex)
! I can't find file `dehypht-x-2014-05-21.tex'.
\addlanguage ...me =#5 \uselanguage {#1}\input #2 
                                                  \if *#3*\else \input #3 \f...
l.32 ...4-05-21}{dehypht-x-2014-05-21.tex}{}{2}{2}

(Press Enter to retry, or Control-D to exit)
Please type another input file name: 
! Emergency stop.
\addlanguage ...me =#5 \uselanguage {#1}\input #2 
                                                  \if *#3*\else \input #3 \f...
l.32 ...4-05-21}{dehypht-x-2014-05-21.tex}{}{2}{2}

No pages of output.
Transcript written on xetex.log.
mktexfmt [ERROR]: call to `xetex -ini  -jobname=xetex -progname=xetex -etex xetex.ini' returned error code 1
mktexfmt [ERROR]: `xetex -ini  -jobname=xetex -progname=xetex -etex xetex.ini' failed
mktexfmt [INFO]: Disabled formats: 10
mktexfmt [INFO]: Not selected formats: 45
mktexfmt [INFO]: Failure during builds: 1
I can't find the format file `xetex.fmt'!
```

I've also spotted this in the build log:

```
Wrapping './bin/xelatex'head: cannot open 'xetex' for reading: No such file or directory

Wrapping './bin/xelollipop'head: cannot open 'xetex' for reading: No such file or directory


```
