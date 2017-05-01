From: "aloiscochard" <aloiscochard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install `displaylink`.
Date: Mon, 01 May 2017 14:06:53 +0000
Message-ID: <25169.c298339126@nixpkgs.nixlore.dev>
In-Reply-To: <25169@nixpkgs.nixlore.dev>
References: <25169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25169#issuecomment-298339126
X-GitHub-Login: aloiscochard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar thanks a lot for giving help on this!

I just tried to rebuild my system using your branch, but I got what seems to be the same error but the log is somewhat different, so here it is:
```
/tmp/nix-build-displaylink-1.1.62.drv-0/evdi-fe779940ff9fc7b512019619e24a5b22e4070f6a-src/module/evdi_modeset.c: In function 'evdi_modeset_init':
/tmp/nix-build-displaylink-1.1.62.drv-0/evdi-fe779940ff9fc7b512019619e24a5b22e4070f6a-src/module/evdi_modeset.c:375:2: error: implicit declaration of function 'drm_mode_create_dirty_info_property' [-Werror=implicit-function-declaration]
  drm_mode_create_dirty_info_property(dev);
  ^
Unescaped left brace in regex is deprecated, passed through in regex; marked by <-- HERE in m/\${ <-- HERE ([^ \t=:+{}]+)}/ at /nix/store/nwfzvizl2ds35ndimx2dw5ihskv4b63x-automake-1.15/bin/automake line 3936.
automake: warning: autoconf input should be named 'configure.ac', not 'configure.in'
cc1: some warnings being treated as errors
make[4]: *** [/nix/store/p0la7ablq2mv27gv951frf4s2q1wx12v-linux-4.9.24-dev/lib/modules/4.9.24/source/scripts/Makefile.build:294: /tmp/nix-build-displaylink-1.1.62.drv-0/evdi-fe779940ff9fc7b512019619e24a5b22e4070f6a-src/module/evdi_modeset.
o] Error 1                                                                                                                                                                                                                                     make[3]: *** [/nix/store/p0la7ablq2mv27gv951frf4s2q1wx12v-linux-4.9.24-dev/lib/modules/4.9.24/source/Makefile:1490: _module_/tmp/nix-build-displaylink-1.1.62.drv-0/evdi-fe779940ff9fc7b512019619e24a5b22e4070f6a-src/module] Error 2
make[2]: *** [Makefile:150: sub-make] Error 2
make[1]: *** [Makefile:24: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/p0la7ablq2mv27gv951frf4s2q1wx12v-linux-4.9.24-dev/lib/modules/4.9.24/build'
make: *** [Makefile:55: module] Error 2
builder for ‘/nix/store/4x4xq042xzpzrnxsynn3phr7mp3ak3gq-displaylink-1.1.62.drv’ failed with exit code 2
building path(s) ‘/nix/store/n5v1r6x0b79s2hngp922fp7x2ndpj8la-other.pam’
cannot build derivation ‘/nix/store/y15kvw1n9v2bhjda1ivimll7jirj537s-xserver.conf.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/125i4i5rxdffmlx18qp90nxahcq43q99-etc.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/d5xyfw0x8svgwr4rfsd24dwaf4aaw5kr-skype-4.3.0.37’
building path(s) ‘/nix/store/91hyvlp9lln1swmd46wliwbc3cxmb9dp-spotify-1.0.53.758.gde3fc4b2-33’
building path(s) ‘/nix/store/106dwk450h41m06il2ilc24vpclwxnmq-unrar-5.4.5’
building path(s) ‘/nix/store/dr181bgv34y9c7f09r1a43n03165m7m7-xmonad-with-packages’
cannot build derivation ‘/nix/store/6xr9b7qm2mnrmwb39g8yf72krh12yg8s-nixos-system-opus-17.09.git.5c7f466.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/6xr9b7qm2mnrmwb39g8yf72krh12yg8s-nixos-system-opus-17.09.git.5c7f466.drv’ failed
```
Do you have an other idea?

Thanks again!
