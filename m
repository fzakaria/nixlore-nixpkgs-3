From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Tue, 08 Sep 2015 14:56:22 +0000
Message-ID: <287.c138592008@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-138592008
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the second log again now. Potentially interesting parts are:

```
fmtutil [ERROR]: call to `xetex -ini  -jobname=xetex -progname=xetex -etex xetex.ini' returned error code 1
```

in the build log, and

```
(/nix/store/bj2mf43q3z33rz4xrxvclbjbk303s00i-texlive-combined-2015/share/texmf/
tex/generic/hyphen/hyphen.tex)
! I can't find file `dehypht-x-2014-05-21.tex'.
\addlanguage ...me =#5 \uselanguage {#1}\input #2 
                                                  \if *#3*\else \input #3 \f...
l.32 ...4-05-21}{dehypht-x-2014-05-21.tex}{}{2}{2}
```

and

```
mktexfmt [ERROR]: call to `xetex -ini  -jobname=xetex -progname=xetex -etex xetex.ini' returned error code 1
mktexfmt [ERROR]: `xetex -ini  -jobname=xetex -progname=xetex -etex xetex.ini' failed
mktexfmt [INFO]: Disabled formats: 10
mktexfmt [INFO]: Not selected formats: 45
mktexfmt [INFO]: Failure during builds: 1
I can't find the format file `xetex.fmt'!
```

in the compiling log.
