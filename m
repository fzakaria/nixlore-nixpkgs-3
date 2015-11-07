From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: ffmpeg build failure
Date: Sat, 07 Nov 2015 14:32:41 +0000
Message-ID: <10827.c154710612@nixpkgs.nixlore.dev>
In-Reply-To: <10827@nixpkgs.nixlore.dev>
References: <10827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10827#issuecomment-154710612
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a similar issue on darwin pure.
```
$ uname -a
Darwin Voodoo-Lady.local 15.0.0 Darwin Kernel Version 15.0.0: Sat Sep 19 15:53:46 PDT 2015; root:xnu-3247.10.11~1/RELEASE_X86_64 x86_64
$ cat ~/.nixpkgs/config.nix
{
  allowUnfree = true;
  allowBroken = true;
  replaceStdenv = { pkgs }: pkgs.allStdenvs.stdenvDarwinPure;
}
$ nix-env -i ffmpeg
<snip>
clang -DHAVE_CONFIG_H -I. -I.. -I../libaudiofile    -g -O2 -c adddcoffset.c
/nix/store/jxbyzscwyrrhcd2nn7hw71inbrz1zvng-bash-4.3-p42/bin/bash ../libtool --tag=CC   --mode=link clang  -g -O2   -o adddcoffset adddcoffset.o ../libaudiofile/libaudiofile.la
libtool: link: clang -g -O2 -o .libs/adddcoffset adddcoffset.o  ../libaudiofile/.libs/libaudiofile.dylib -lm
clang -DHAVE_CONFIG_H -I. -I.. -I../libaudiofile    -g -O2 -c power.c
/nix/store/jxbyzscwyrrhcd2nn7hw71inbrz1zvng-bash-4.3-p42/bin/bash ../libtool --tag=CC   --mode=link clang  -g -O2   -o power p


ower.o ../libaudiofile/libaudiofile.la -lm


libtool: link: clang -g -O2 -o .libs/power power.o  ../libaudiofile/.libs/libaudiofile.dylib -lm
clang -DHAVE_CONFIG_H -I. -I.. -I../libaudiofile    -g -O2 -c osxplay.c
osxplay.c:47:10: fatal error: 'CoreServices/CoreServices.h' file not found
#include <CoreServices/CoreServices.h>
         ^
1 error generated.
Makefile:365: recipe for target 'osxplay.o' failed
make[2]: *** [osxplay.o] Error 1
make[2]: Leaving directory '/private/var/folders/5c/vpb0xhs56bb2rq2dgmw0pc540000gn/T/nix-build-audiofile-0.3.6.drv-0/audiofile-0.3.6/examples'
Makefile:408: recipe for target 'all-recursive' failed
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory '/private/var/folders/5c/vpb0xhs56bb2rq2dgmw0pc540000gn/T/nix-build-audiofile-0.3.6.drv-0/audiofile-0.3.6'
Makefile:312: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/adx5ww2zyjg0qxm79y78aww91isjsdgg-audiofile-0.3.6.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/xf5n41xyak19qahyzqcbnxxz2s1j2vf6-SDL-1.2.15.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/6r64ca65c7123xcjx4ga26xfcmr2y4d6-soxr-0.1.2-Source.tar.xz’
killing process 26222
cannot build derivation ‘/nix/store/6nxkdbx628j4llvr1kk7xkgwsdqcqmsh-ffmpeg-2.7.2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/6nxkdbx628j4llvr1kk7xkgwsdqcqmsh-ffmpeg-2.7.2.drv’ failed
```
