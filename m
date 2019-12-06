From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dvisvgm upstream version
Date: Fri, 06 Dec 2019 04:24:17 +0000
Message-ID: <75070.c562426832@nixpkgs.nixlore.dev>
In-Reply-To: <75070@nixpkgs.nixlore.dev>
References: <75070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75070#issuecomment-562426832
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl it's been reported [here](https://github.com/mgieseki/dvisvgm/issues/118). The issue is apparently fixed in dvisvgm 2.7.2 (ours is 2.6.3).

Here's an additional MWE to test.

mwe.tex:
```latex
\documentclass{article}
\begin{document}
  mwe
\end{document}
```
`$ pdflatex mwe.tex`
```
$ dvisvgm -P mwe.pdf -n -b min -o mwe.svg

 *** WARNING - you have selected SAFER, indicating you want Ghostscript
               to execute in a safer environment, but at the same time
               have selected DELAYBIND. Unless you use this option with
               care (and specifically, remember to call .bindnow) it is
               possible that malicious code may be able to evade the
               limited security offered by the SAFER option.

 *** WARNING - you have selected SAFER, indicating you want Ghostscript
               to execute in a safer environment, but at the same time
               have selected WRITESYSTEMDICT. Unless you use this option with
               care and specifically, remember to execute code like:
                      "systemdict readonly pop"
           PostScript error: undefined in GS_PDF_ProcSet
Operand stack:
    mwe.pdf
```

The same example with v2.8.1 (in the build expression above) works fine.
