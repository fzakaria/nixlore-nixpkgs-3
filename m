From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yabar: minor derivation improvements
Date: Mon, 11 Sep 2017 21:15:18 +0000
Message-ID: <29184.c328660798@nixpkgs.nixlore.dev>
In-Reply-To: <29184@nixpkgs.nixlore.dev>
References: <29184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29184#issuecomment-328660798
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I tried adding `docbook_xsl` to `buildInputs` and then `a2x` can build the documentation OK:
```
$ nix-build --check -A yabar-unstable
checking path(s) ‘/nix/store/w6mq8gw6kbs50y5iy1y5j1f6l3156q1n-yabar-unstable-2017-09-09’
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
a2x --no-xmllint --doctype manpage --format manpage "doc/yabar.1.asciidoc"
glibPreInstallPhase
installing
install flags: install SHELL=/nix/store/nm9h53kd0ngh28wm42rivh2lc2d69nzl-bash-4.4-p12/bin/bash DESTDIR=\$\(out\) PREFIX=/ gsettingsschemadir=/nix/store/w6mq8gw6kbs50y5iy1y5j1f6l3156q1n-yabar-unstable-2017-09-09/share/gsettings-schemas/yabar-unstable-2017-09-09/glib-2.0/schemas/
mkdir -p "/nix/store/w6mq8gw6kbs50y5iy1y5j1f6l3156q1n-yabar-unstable-2017-09-09//bin"
cp -pf yabar "/nix/store/w6mq8gw6kbs50y5iy1y5j1f6l3156q1n-yabar-unstable-2017-09-09//bin"
mkdir -p "/nix/store/w6mq8gw6kbs50y5iy1y5j1f6l3156q1n-yabar-unstable-2017-09-09//share/man"/man1
cp -pf "doc/yabar.1" "/nix/store/w6mq8gw6kbs50y5iy1y5j1f6l3156q1n-yabar-unstable-2017-09-09//share/man/man1"
'examples/example.config' -> '/nix/store/w6mq8gw6kbs50y5iy1y5j1f6l3156q1n-yabar-unstable-2017-09-09/share/yabar/examples/example.config'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w6mq8gw6kbs50y5iy1y5j1f6l3156q1n-yabar-unstable-2017-09-09
shrinking /nix/store/w6mq8gw6kbs50y5iy1y5j1f6l3156q1n-yabar-unstable-2017-09-09/bin/yabar
gzipping man pages under /nix/store/w6mq8gw6kbs50y5iy1y5j1f6l3156q1n-yabar-unstable-2017-09-09/share/man/
stripping (with flags -S) in /nix/store/w6mq8gw6kbs50y5iy1y5j1f6l3156q1n-yabar-unstable-2017-09-09/bin 
patching script interpreter paths in /nix/store/w6mq8gw6kbs50y5iy1y5j1f6l3156q1n-yabar-unstable-2017-09-09
checking for references to /tmp/nix-build-yabar-unstable-2017-09-09.drv-0 in /nix/store/w6mq8gw6kbs50y5iy1y5j1f6l3156q1n-yabar-unstable-2017-09-09...
/nix/store/w6mq8gw6kbs50y5iy1y5j1f6l3156q1n-yabar-unstable-2017-09-09
```
