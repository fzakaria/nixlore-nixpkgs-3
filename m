From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LaTeX cards in Anki render blank
Date: Fri, 13 Dec 2019 14:18:36 +0000
Message-ID: <59091.c565457008@nixpkgs.nixlore.dev>
In-Reply-To: <59091@nixpkgs.nixlore.dev>
References: <59091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59091#issuecomment-565457008
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
cat >test.tex <<EOF
\documentclass[12pt]{article}
\begin{document}
Hello world!
\$Hello world!\$ %math mode
\end{document}
EOF
```
dvipng works on release-19.09:
```
# nix-shell -I nixpkgs=channel:nixos-19.09 -p texlive.combined.scheme-full --run "latex test.tex && echo ----- && dvipng test.dvi"
This is pdfTeX, Version 3.14159265-2.6-1.40.19 (TeX Live 2018/NixOS.org) (preloaded format=latex)
 restricted \write18 enabled.
entering extended mode
(./test.tex
LaTeX2e <2018-12-01>

(/nix/store/q8j4sv8syxx0j0f2q1rx8id0myhzj6cm-texlive-combined-full-2018/share/t
exmf/tex/latex/base/article.cls
Document Class: article 2018/09/03 v1.4i Standard LaTeX document class

(/nix/store/q8j4sv8syxx0j0f2q1rx8id0myhzj6cm-texlive-combined-full-2018/share/t
exmf/tex/latex/base/size12.clo)) (./test.aux) [1] (./test.aux) )
Output written on test.dvi (1 page, 308 bytes).
Transcript written on test.log.
-----
This is /nix/store/19nj84gzbddd3bv1cwwifdvxqa4p2ar5-texlive-dvipng.bin-2018/bin/dvipng (dvipng (TeX Live)) 1.15 Copyright 2002-2015 Jan-Ake Larsson
warning: kpathsea: configuration file texmf.cnf not found in these directories: /nix/store/19nj84gzbddd3bv1cwwifdvxqa4p2ar5-texlive-dvipng.bin-2018/bin:/nix/store/19nj84gzbddd3bv1cwwifdvxqa4p2ar5-texlive-dvipng.bin-2018/bin/share/texmf-local/web2c:/nix/store/19nj84gzbddd3bv1cwwifdvxqa4p2ar5-texlive-dvipng.bin-2018/bin/share/texmf-dist/web2c:/nix/store/19nj84gzbddd3bv1cwwifdvxqa4p2ar5-texlive-dvipng.bin-2018/bin/share/texmf/web2c:/nix/store/19nj84gzbddd3bv1cwwifdvxqa4p2ar5-texlive-dvipng.bin-2018/bin/texmf-local/web2c:/nix/store/19nj84gzbddd3bv1cwwifdvxqa4p2ar5-texlive-dvipng.bin-2018/bin/texmf-dist/web2c:/nix/store/19nj84gzbddd3bv1cwwifdvxqa4p2ar5-texlive-dvipng.bin-2018/bin/texmf/web2c:/nix/store/19nj84gzbddd3bv1cwwifdvxqa4p2ar5-texlive-dvipng.bin-2018:/nix/store/19nj84gzbddd3bv1cwwifdvxqa4p2ar5-texlive-dvipng.bin-2018/share/texmf-local/web2c:/nix/store/19nj84gzbddd3bv1cwwifdvxqa4p2ar5-texlive-dvipng.bin-2018/share/texmf-dist/web2c:/nix/store/19nj84gzbddd3bv1cwwifdvxqa4p2ar5-texlive-dvipng.bin-2018/share/texmf/web2c:/nix/store/19nj84gzbddd3bv1cwwifdvxqa4p2ar5-texlive-dvipng.bin-2018/texmf-local/web2c:/nix/store/19nj84gzbddd3bv1cwwifdvxqa4p2ar5-texlive-dvipng.bin-2018/texmf-dist/web2c:/nix/store/19nj84gzbddd3bv1cwwifdvxqa4p2ar5-texlive-dvipng.bin-2018/texmf/web2c:/nix/texmf-local/web2c:/nix/store:/nix/store/share/texmf-local/web2c:/nix/store/share/texmf-dist/web2c:/nix/store/share/texmf/web2c:/nix/store/texmf-local/web2c:/nix/store/texmf-dist/web2c:/nix/store/texmf/web2c.
/nix/store/19nj84gzbddd3bv1cwwifdvxqa4p2ar5-texlive-dvipng.bin-2018/bin/dvipng warning: cannot find ps2pk.map, nor psfonts.map 
kpathsea: Running mktexpk --mfmode cx --bdpi 300 --mag 1+100/300 --dpi 400 cmr12
mktexpk: ~/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmr12.400pk already exists.

kpathsea: Running mktexpk --mfmode cx --bdpi 300 --mag 1+100/300 --dpi 400 cmmi12
mktexpk: ~/.texlive2018/texmf-var/fonts/pk/cx/public/cm/cmmi12.400pk already exists.
[1] 
```
And doesn't work with on master:
```
# nix-shell -I nixpkgs=channel:nixpkgs-unstable -p texlive.combined.scheme-full --run "latex test.tex && echo ----- && dvipng test.dvi"
This is pdfTeX, Version 3.14159265-2.6-1.40.20 (TeX Live 2019/NixOS.org) (preloaded format=latex)
 restricted \write18 enabled.
entering extended mode
(./test.tex
LaTeX2e <2019-10-01> patch level 1

(/nix/store/b7q1dq014wggzvilw66g3r9614p6wgfi-texlive-combined-full-2019/share/t
exmf/tex/latex/base/article.cls
Document Class: article 2019/08/27 v1.4j Standard LaTeX document class

(/nix/store/b7q1dq014wggzvilw66g3r9614p6wgfi-texlive-combined-full-2019/share/t
exmf/tex/latex/base/size12.clo)) (./test.aux) [1] (./test.aux) )
Output written on test.dvi (1 page, 308 bytes).
Transcript written on test.log.
-----
This is /nix/store/dzgmba01xqk747kk2p77mwv10q6qv344-texlive-dvipng.bin-2019/bin/dvipng 1.16 Copyright 2002-2015, 2019 Jan-Ake Larsson
warning: kpathsea: configuration file texmf.cnf not found in these directories: /nix/store/dzgmba01xqk747kk2p77mwv10q6qv344-texlive-dvipng.bin-2019/bin:/nix/store/dzgmba01xqk747kk2p77mwv10q6qv344-texlive-dvipng.bin-2019/bin/share/texmf-local/web2c:/nix/store/dzgmba01xqk747kk2p77mwv10q6qv344-texlive-dvipng.bin-2019/bin/share/texmf-dist/web2c:/nix/store/dzgmba01xqk747kk2p77mwv10q6qv344-texlive-dvipng.bin-2019/bin/share/texmf/web2c:/nix/store/dzgmba01xqk747kk2p77mwv10q6qv344-texlive-dvipng.bin-2019/bin/texmf-local/web2c:/nix/store/dzgmba01xqk747kk2p77mwv10q6qv344-texlive-dvipng.bin-2019/bin/texmf-dist/web2c:/nix/store/dzgmba01xqk747kk2p77mwv10q6qv344-texlive-dvipng.bin-2019/bin/texmf/web2c:/nix/store/dzgmba01xqk747kk2p77mwv10q6qv344-texlive-dvipng.bin-2019:/nix/store/dzgmba01xqk747kk2p77mwv10q6qv344-texlive-dvipng.bin-2019/share/texmf-local/web2c:/nix/store/dzgmba01xqk747kk2p77mwv10q6qv344-texlive-dvipng.bin-2019/share/texmf-dist/web2c:/nix/store/dzgmba01xqk747kk2p77mwv10q6qv344-texlive-dvipng.bin-2019/share/texmf/web2c:/nix/store/dzgmba01xqk747kk2p77mwv10q6qv344-texlive-dvipng.bin-2019/texmf-local/web2c:/nix/store/dzgmba01xqk747kk2p77mwv10q6qv344-texlive-dvipng.bin-2019/texmf-dist/web2c:/nix/store/dzgmba01xqk747kk2p77mwv10q6qv344-texlive-dvipng.bin-2019/texmf/web2c:/nix/texmf-local/web2c:/nix/store:/nix/store/share/texmf-local/web2c:/nix/store/share/texmf-dist/web2c:/nix/store/share/texmf/web2c:/nix/store/texmf-local/web2c:/nix/store/texmf-dist/web2c:/nix/store/texmf/web2c.
/nix/store/dzgmba01xqk747kk2p77mwv10q6qv344-texlive-dvipng.bin-2019/bin/dvipng warning: cannot find ps2pk.map, nor psfonts.map 
kpathsea: Running mktexpk --mfmode cx --bdpi 300 --mag 1+100/300 --dpi 400 cmr12
mktexpk: ~/.texlive2019/texmf-var/fonts/pk/cx/public/cm/cmr12.400pk already exists.
[1
/nix/store/dzgmba01xqk747kk2p77mwv10q6qv344-texlive-dvipng.bin-2019/bin/dvipng: Fatal error, PK file ~/.texlive2019/texmf-var/fonts/pk/cx/public/cm/cmr12.400pk ends prematurely
```
Wiping ~/.texlive2019 doesn't help. Is this the error you have, @sternenseemann?

This however doesn't seem to be the same issue as @maxkrieger had.
