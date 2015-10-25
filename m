From: "benmont" <benmont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: mosh: v1.2.5 fails to build
Date: Sun, 25 Oct 2015 20:41:08 +0000
Message-ID: <10611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10611
X-GitHub-Login: benmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Machine info:

$ uname -a
Darwin tattoo 15.0.0 Darwin Kernel Version 15.0.0: Wed Aug 26 16:57:32 PDT 2015; root:xnu-3247.1.106~1/RELEASE_X86_64 x86_64 i386 Macmini7,1 Darwin

End of build log:
```
make  all-recursive
make[1]: Entering directory '/private/var/folders/q7/3bmqjbs50cz9jzz0k69n820m0000gp/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5'
Making all in src
make[2]: Entering directory '/private/var/folders/q7/3bmqjbs50cz9jzz0k69n820m0000gp/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5/src'
Making all in protobufs
make[3]: Entering directory '/private/var/folders/q7/3bmqjbs50cz9jzz0k69n820m0000gp/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5/src/protobufs'
  GEN      userinput.pb.cc
  GEN      hostinput.pb.cc
  GEN      transportinstruction.pb.cc
make  all-am
make[4]: Entering directory '/private/var/folders/q7/3bmqjbs50cz9jzz0k69n820m0000gp/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5/src/protobufs'
  CXX      userinput.pb.o
  CXX      hostinput.pb.o
  CXX      transportinstruction.pb.o
  AR       libmoshprotos.a
make[4]: Leaving directory '/private/var/folders/q7/3bmqjbs50cz9jzz0k69n820m0000gp/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5/src/protobufs'
make[3]: Leaving directory '/private/var/folders/q7/3bmqjbs50cz9jzz0k69n820m0000gp/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5/src/protobufs'
Making all in util
make[3]: Entering directory '/private/var/folders/q7/3bmqjbs50cz9jzz0k69n820m0000gp/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5/src/util'
  CXX      locale_utils.o
  CXX      swrite.o
  CXX      select.o
  CXX      timestamp.o
  CXX      pty_compat.o
pty_compat.cc:42:10: fatal error: 'sys/stropts.h' file not found
#include <sys/stropts.h>
         ^
1 error generated.
Makefile:352: recipe for target 'pty_compat.o' failed
make[3]: *** [pty_compat.o] Error 1
make[3]: Leaving directory '/private/var/folders/q7/3bmqjbs50cz9jzz0k69n820m0000gp/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5/src/util'
Makefile:331: recipe for target 'all-recursive' failed
make[2]: *** [all-recursive] Error 1
make[2]: Leaving directory '/private/var/folders/q7/3bmqjbs50cz9jzz0k69n820m0000gp/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5/src'
Makefile:378: recipe for target 'all-recursive' failed
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory '/private/var/folders/q7/3bmqjbs50cz9jzz0k69n820m0000gp/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5'
Makefile:318: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/348zch7hhrr4abb6zslyc3lhqjjrj3pa-mosh-1.2.5.drv’ failed with exit code 2
error: build of ‘/nix/store/348zch7hhrr4abb6zslyc3lhqjjrj3pa-mosh-1.2.5.drv’ failed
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
subprocess.CalledProcessError: Command '['nix-env', '-iA', '--show-trace', 'nixpkgs.mosh']' returned non-zero exit status 100
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10611
