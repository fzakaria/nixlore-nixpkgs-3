From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Sat, 03 Feb 2018 16:04:01 +0000
Message-ID: <34387.c362826545@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-362826545
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the makefile for the english docs is executed in both cases. In the successful case:
```
[giac-1.2.3.47.p0] Making install in en
[giac-1.2.3.47.p0] make[5]: Entering directory '/nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/var/tmp/sage/build/giac-1.2.3.47.p0/src/doc/en'
[giac-1.2.3.47.p0] make[6]: Entering directory '/nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/var/tmp/sage/build/giac-1.2.3.47.p0/src/doc/en'
[giac-1.2.3.47.p0] make[6]: Nothing to be done for 'install-exec-am'.
[giac-1.2.3.47.p0] /nix/store/9a7psw26gvqk67xiw54y4jlfqyakf241-texlive-combined-2017/bin/dvips -o cascmd_en.ps cascmd_en.dvi
[giac-1.2.3.47.p0] This is dvips(k) 5.997 Copyright 2017 Radical Eye Software (www.radicaleye.com)

...

[giac-1.2.3.47.p0] /nix/store/9a7psw26gvqk67xiw54y4jlfqyakf241-texlive-combined-2017/bin/dvips -o cas.ps cas.dvi
[giac-1.2.3.47.p0] This is dvips(k) 5.997 Copyright 2017 Radical Eye Software (www.radicaleye.com)

...

[giac-1.2.3.47.p0] /nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash /nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/var/tmp/sage/build/giac-1.2.3.47.p0/src/config/install-sh -d /nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/share/giac/doc/en
[giac-1.2.3.47.p0] /nix/store/qd55j183ym04y43aam889xkimq704rdx-coreutils-8.29/bin/install -c -m 644 troussesurvie_en.pdf /nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/share/giac/doc/en
[giac-1.2.3.47.p0] /nix/store/qd55j183ym04y43aam889xkimq704rdx-coreutils-8.29/bin/install -c -m 644 cascmd_en.ps casinter.ps cas.ps /nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/share/giac/doc/en
[giac-1.2.3.47.p0] for dd in casinter cascmd_en; do \
[giac-1.2.3.47.p0] 	/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash /nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/var/tmp/sage/build/giac-1.2.3.47.p0/src/config/install-sh -d /nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/share/giac/doc/en/$dd ; \
[giac-1.2.3.47.p0] done
[giac-1.2.3.47.p0] for dd in casinter cascmd_en; do \
[giac-1.2.3.47.p0] 	/nix/store/qd55j183ym04y43aam889xkimq704rdx-coreutils-8.29/bin/install -c -m 644 ./$dd/* /nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/share/giac/doc/en/$dd ; \
[giac-1.2.3.47.p0] done
[giac-1.2.3.47.p0] /nix/store/qd55j183ym04y43aam889xkimq704rdx-coreutils-8.29/bin/install -c -m 644 html_mall html_mtt html_vall xcasmenu xcasex keywords  /nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/share/giac/doc/en
[giac-1.2.3.47.p0]  /nix/store/qd55j183ym04y43aam889xkimq704rdx-coreutils-8.29/bin/mkdir -p '/nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/share/doc/giac/en'
[giac-1.2.3.47.p0]  /nix/store/qd55j183ym04y43aam889xkimq704rdx-coreutils-8.29/bin/install -c -m 644 html_mall html_mtt html_vall xcasmenu xcasex keywords '/nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/share/doc/giac/en'
[giac-1.2.3.47.p0]  /nix/store/qd55j183ym04y43aam889xkimq704rdx-coreutils-8.29/bin/mkdir -p '/nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/share/info'
[giac-1.2.3.47.p0]  /nix/store/qd55j183ym04y43aam889xkimq704rdx-coreutils-8.29/bin/install -c -m 644 ./giac_us.info '/nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/share/info'
[giac-1.2.3.47.p0]  install-info --info-dir='/nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/share/info' '/nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/share/info/giac_us.info'
[giac-1.2.3.47.p0] make[6]: Leaving directory '/nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/var/tmp/sage/build/giac-1.2.3.47.p0/src/doc/en'
[giac-1.2.3.47.p0] make[5]: Leaving directory '/nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/var/tmp/sage/build/giac-1.2.3.47.p0/src/doc/en'
[giac-1.2.3.47.p0] Making install in es
```
It then goes on and installs the freshly produced `.ps` files.

In the unsuccessful case, it apperently tries to build the `.dvi` files first:

```
[giac-1.2.3.47.p0] Making install in en
[giac-1.2.3.47.p0] make[5]: Entering directory '/nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/var/tmp/sage/build/giac-1.2.3.47.p0/src/doc/en'
[giac-1.2.3.47.p0] make[6]: Entering directory '/nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/var/tmp/sage/build/giac-1.2.3.47.p0/src/doc/en'
[giac-1.2.3.47.p0] make[6]: Nothing to be done for 'install-exec-am'.
[giac-1.2.3.47.p0] TEXINPUTS=.:$TEXINPUTS hevea -fix casinter.tex 
[giac-1.2.3.47.p0] TEXINPUTS=.:$TEXINPUTS hevea -fix cascmd_en.tex 
[giac-1.2.3.47.p0] TEXINPUTS=.:$TEXINPUTS /nix/store/9a7psw26gvqk67xiw54y4jlfqyakf241-texlive-combined-2017/bin/latex cascmd_en.tex
[giac-1.2.3.47.p0] This is pdfTeX, Version 3.14159265-2.6-1.40.18 (TeX Live 2017/NixOS.org) (preloaded format=latex)

...

[giac-1.2.3.47.p0] ! LaTeX Error: File `xcolor.sty' not found.

...

[giac-1.2.3.47.p0] Fixpoint reached in 2 step(s)
[giac-1.2.3.47.p0] tdir=`echo cascmd_en.tex | sed -e 's/\.tex//'`; \
[giac-1.2.3.47.p0] /nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash /nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/var/tmp/sage/build/giac-1.2.3.47.p0/src/config/install-sh -d $tdir ; \
[giac-1.2.3.47.p0] hacha $tdir.html -o $tdir/index.html ; \
[giac-1.2.3.47.p0] touch $tdir.png ; \
[giac-1.2.3.47.p0] cp -f $tdir*.png $tdir
[giac-1.2.3.47.p0] cascmd_en.html:2106: Warning, cannot find anchor: sec%3AGcd

...

[giac-1.2.3.47.p0] touch cascmd_en.stamp
[giac-1.2.3.47.p0] make[6]: Leaving directory '/nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/var/tmp/sage/build/giac-1.2.3.47.p0/src/doc/en'
[giac-1.2.3.47.p0] make[5]: *** [Makefile:590: install-am] Error 2
[giac-1.2.3.47.p0] make[5]: Leaving directory '/nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/var/tmp/sage/build/giac-1.2.3.47.p0/src/doc/en'
[giac-1.2.3.47.p0] make[4]: *** [Makefile:428: install-recursive] Error 1
[giac-1.2.3.47.p0] make[4]: Leaving directory '/nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/var/tmp/sage/build/giac-1.2.3.47.p0/src/doc'
[giac-1.2.3.47.p0] make[3]: *** [Makefile:402: install-recursive] Error 1
[giac-1.2.3.47.p0] make[3]: Leaving directory '/nix/store/315gj57l4vi93jm77yx4xgc0bp4qv509-sage-8.1/var/tmp/sage/build/giac-1.2.3.47.p0/src'
[giac-1.2.3.47.p0] Error installing Giac.
```

Which fails. So for some reason `make` thinks its necessary to rebuild the `.dvi` files. That might be some timestamping issue, but I'm not sure how to proceed.
