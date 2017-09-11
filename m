From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yabar: minor derivation improvements
Date: Mon, 11 Sep 2017 17:01:10 +0000
Message-ID: <29184.c328592898@nixpkgs.nixlore.dev>
In-Reply-To: <29184@nixpkgs.nixlore.dev>
References: <29184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29184#issuecomment-328592898
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried building and get some error:
```
$ nix-build -A yabar-unstable
these derivations will be built:
  /nix/store/g0lsbyzj51if2n7kskg7wh2xilpkrlrh-yabar-unstable-2017-09-09.drv
building path(s) ‘/nix/store/y75vx5zp8n98yl1hfgxhr6m47hhc56bk-yabar-unstable-2017-09-09’
unpacking sources
unpacking source archive /nix/store/9cjz85ir9b2zq7df4d08yn2kb79srqg0-yabar-d3934344ba27f5bdf122bf74daacee6d49284dab-src
source root is yabar-d3934344ba27f5bdf122bf74daacee6d49284dab-src
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/nm9h53kd0ngh28wm42rivh2lc2d69nzl-bash-4.4-p12/bin/bash DESTDIR=\$\(out\) PREFIX=/
gcc -std=c99 -Iinclude -pedantic -Wall -flto -O2 `pkg-config --cflags pango pangocairo libconfig gdk-pixbuf-2.0 alsa` -DVERSION=\"unstable-2017-09-09\" -D_POSIX_C_SOURCE=199309L -DYA_INTERNAL -DYA_DYN_COL -DYA_ENV_VARS -DYA_INTERNAL_EWMH -DYA_ICON -DYA_NOWIN_COL -DYA_MUTEX -DYA_VAR_WIDTH -DYA_BSPWM  -c -o src/ya_parse.o src/ya_parse.c
gcc -std=c99 -Iinclude -pedantic -Wall -flto -O2 `pkg-config --cflags pango pangocairo libconfig gdk-pixbuf-2.0 alsa` -DVERSION=\"unstable-2017-09-09\" -D_POSIX_C_SOURCE=199309L -DYA_INTERNAL -DYA_DYN_COL -DYA_ENV_VARS -DYA_INTERNAL_EWMH -DYA_ICON -DYA_NOWIN_COL -DYA_MUTEX -DYA_VAR_WIDTH -DYA_BSPWM  -c -o src/ya_exec.o src/ya_exec.c
gcc -std=c99 -Iinclude -pedantic -Wall -flto -O2 `pkg-config --cflags pango pangocairo libconfig gdk-pixbuf-2.0 alsa` -DVERSION=\"unstable-2017-09-09\" -D_POSIX_C_SOURCE=199309L -DYA_INTERNAL -DYA_DYN_COL -DYA_ENV_VARS -DYA_INTERNAL_EWMH -DYA_ICON -DYA_NOWIN_COL -DYA_MUTEX -DYA_VAR_WIDTH -DYA_BSPWM  -c -o src/ya_draw.o src/ya_draw.c
gcc -std=c99 -Iinclude -pedantic -Wall -flto -O2 `pkg-config --cflags pango pangocairo libconfig gdk-pixbuf-2.0 alsa` -DVERSION=\"unstable-2017-09-09\" -D_POSIX_C_SOURCE=199309L -DYA_INTERNAL -DYA_DYN_COL -DYA_ENV_VARS -DYA_INTERNAL_EWMH -DYA_ICON -DYA_NOWIN_COL -DYA_MUTEX -DYA_VAR_WIDTH -DYA_BSPWM  -c -o src/ya_main.o src/ya_main.c
gcc -std=c99 -Iinclude -pedantic -Wall -flto -O2 `pkg-config --cflags pango pangocairo libconfig gdk-pixbuf-2.0 alsa` -DVERSION=\"unstable-2017-09-09\" -D_POSIX_C_SOURCE=199309L -DYA_INTERNAL -DYA_DYN_COL -DYA_ENV_VARS -DYA_INTERNAL_EWMH -DYA_ICON -DYA_NOWIN_COL -DYA_MUTEX -DYA_VAR_WIDTH -DYA_BSPWM  -c -o src/intern_blks/ya_intern.o src/intern_blks/ya_intern.c
gcc -flto -O2 -o yabar src/ya_parse.o src/ya_exec.o src/ya_draw.o src/ya_main.o src/intern_blks/ya_intern.o -liw -lxcb -lpthread -lxcb-randr -lxcb-ewmh -lxcb-icccm -lm `pkg-config --libs pango pangocairo libconfig gdk-pixbuf-2.0 alsa`
/nix/store/nagij3p85d7f8z9fzhz4aygls264b7wx-asciidoc-8.6.9/bin/a2x --no-xmllint --doctype manpage --format manpage "doc/yabar.1.asciidoc"
a2x: ERROR: "xsltproc"  --stringparam callout.graphics 0 --stringparam navig.graphics 0 --stringparam admon.textlabel 1 --stringparam admon.graphics 0  "/nix/store/nagij3p85d7f8z9fzhz4aygls264b7wx-asciidoc-8.6.9/etc/asciidoc/docbook-xsl/manpage.xsl" "/tmp/nix-build-yabar-unstable-2017-09-09.drv-0/yabar-d3934344ba27f5bdf122bf74daacee6d49284dab-src/doc/yabar.1.xml" returned non-zero exit status 5
make: *** [Makefile:32: yabar.1] Error 1
builder for ‘/nix/store/g0lsbyzj51if2n7kskg7wh2xilpkrlrh-yabar-unstable-2017-09-09.drv’ failed with exit code 2
error: build of ‘/nix/store/g0lsbyzj51if2n7kskg7wh2xilpkrlrh-yabar-unstable-2017-09-09.drv’ failed
```
