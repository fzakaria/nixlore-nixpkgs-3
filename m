From: "benmont" <benmont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: ffmpeg build failure
Date: Wed, 04 Nov 2015 16:40:46 +0000
Message-ID: <10827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10827
X-GitHub-Login: benmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Making all in examples
make[2]: Entering directory '/private/var/folders/q7/3bmqjbs50cz9jzz0k69n820m0000gp/T/nix-build-audiofile-0.3.6.drv-0/audiofile-0.3.6/examples'
clang -DHAVE_CONFIG_H -I. -I.. -I../libaudiofile    -g -O2 -c adddcoffset.c
/nix/store/ifmxr73y49plvswmbl97ml105kfg738x-bash-4.3-p42/bin/bash ../libtool --tag=CC   --mode=link clang  -g -O2   -o adddcoffset adddcoffset.o ../libaudiofile/libaudiofile.la
libtool: link: clang -g -O2 -o .libs/adddcoffset adddcoffset.o  ../libaudiofile/.libs/libaudiofile.dylib -lm
clang -DHAVE_CONFIG_H -I. -I.. -I../libaudiofile    -g -O2 -c power.c
/nix/store/ifmxr73y49plvswmbl97ml105kfg738x-bash-4.3-p42/bin/bash ../libtool --tag=CC   --mode=link clang  -g -O2   -o power power.o ../libaudiofile/libaudiofile.la -lm
libtool: link: clang -g -O2 -o .libs/power power.o  ../libaudiofile/.libs/libaudiofile.dylib -lm
clang -DHAVE_CONFIG_H -I. -I.. -I../libaudiofile    -g -O2 -c osxplay.c
osxplay.c:47:10: fatal error: 'CoreServices/CoreServices.h' file not found
#include <CoreServices/CoreServices.h>
         ^
1 error generated.
Makefile:365: recipe for target 'osxplay.o' failed
make[2]: *** [osxplay.o] Error 1
make[2]: Leaving directory '/private/var/folders/q7/3bmqjbs50cz9jzz0k69n820m0000gp/T/nix-build-audiofile-0.3.6.drv-0/audiofile-0.3.6/examples'
Makefile:408: recipe for target 'all-recursive' failed
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory '/private/var/folders/q7/3bmqjbs50cz9jzz0k69n820m0000gp/T/nix-build-audiofile-0.3.6.drv-0/audiofile-0.3.6'
Makefile:312: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/cin1964m684xi0j7vpdxmrf33g798sb0-audiofile-0.3.6.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/2jqq0bdjavab7dphn84ri02bppyw6kz0-SDL-1.2.15.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/bha1icsdh1kkifh5d9hql1rlb6ky4ca5-boehm-gc-7.2f’
killing process 98786
cannot build derivation ‘/nix/store/nvbgz2abzj2wl9pbd9rww73g5ii4ving-ffmpeg-2.7.2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/nvbgz2abzj2wl9pbd9rww73g5ii4ving-ffmpeg-2.7.2.drv’ failed
Traceback (most recent call last):
  File "/nix/store/08cv7hl3mhxvr7f5ywphfg0jxyd5xk42-nox-0.0.2/bin/.nox-wrapped", line 11, in <module>
    sys.exit(main())
  File "/nix/store/3bf8bn66ryfd9aad0pa0d47fifc9v524-python3.4-click-5.1/lib/python3.4/site-packages/click/core.py", line 700, in __call__
    return self.main(*args, **kwargs)
  File "/nix/store/3bf8bn66ryfd9aad0pa0d47fifc9v524-python3.4-click-5.1/lib/python3.4/site-packages/click/core.py", line 680, in main
    rv = self.invoke(ctx)
  File "/nix/store/3bf8bn66ryfd9aad0pa0d47fifc9v524-python3.4-click-5.1/lib/python3.4/site-packages/click/core.py", line 873, in invoke
    return ctx.invoke(self.callback, **ctx.params)
  File "/nix/store/3bf8bn66ryfd9aad0pa0d47fifc9v524-python3.4-click-5.1/lib/python3.4/site-packages/click/core.py", line 508, in invoke
    return callback(*args, **kwargs)
  File "/nix/store/08cv7hl3mhxvr7f5ywphfg0jxyd5xk42-nox-0.0.2/lib/python3.4/site-packages/nox/search.py", line 83, in main
    subprocess.check_call(['nix-env', '-iA', '--show-trace'] + attributes)
  File "/nix/store/j9x359la91dfif21hc4niyxgpyvx3fwz-python3-3.4.3/lib/python3.4/subprocess.py", line 561, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['nix-env', '-iA', '--show-trace', 'nixpkgs.ffmpeg']' returned non-zero exit status 100
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10827
