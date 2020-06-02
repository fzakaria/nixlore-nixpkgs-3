From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.armv7l-hf-multiplatform.talloc fails to build on aarch64
Date: Tue, 02 Jun 2020 17:40:51 +0000
Message-ID: <63043.c637702278@nixpkgs.nixlore.dev>
In-Reply-To: <63043@nixpkgs.nixlore.dev>
References: <63043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63043#issuecomment-637702278
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the [config.log](https://github.com/NixOS/nixpkgs/files/4718754/config.log).
Relevant section:
```
---------------------------------------------------------------------------------
Asking python-config for pyembed '--cflags --libs --ldflags --embed' flags
['/nix/store/grz0f8gr880c1rff3fnxlll9bdiczy8z-python3-3.7.7/bin/python3-config', '--cflags', '--libs', '--ldflags', '--embed']
out: Usage: /nix/store/grz0f8gr880c1rff3fnxlll9bdiczy8z-python3-3.7.7/bin/python3-config --prefix|--exec-prefix|--includes|--libs|--cflags|--ldflags|--extension-suffix|--help|--abiflags|--configdir

not found
from /build/talloc-2.3.1: The configuration failed
---------------------------------------------------------------------------------
Asking python-config for pyembed '--cflags --libs --ldflags' flags
['/nix/store/grz0f8gr880c1rff3fnxlll9bdiczy8z-python3-3.7.7/bin/python3-config', '--cflags', '--libs', '--ldflags']
out: -I/nix/store/grz0f8gr880c1rff3fnxlll9bdiczy8z-python3-3.7.7/include/python3.7m -I/nix/store/grz0f8gr880c1rff3fnxlll9bdiczy8z-python3-3.7.7/include/python3.7m  -Wno-unused-result -Wsign-compare  -DNDEBUG -g -fwrapv -O3 -Wall
-lpython3.7m -lpthread -ldl -lcrypt -lncurses -lutil -lm 
 -L/nix/store/grz0f8gr880c1rff3fnxlll9bdiczy8z-python3-3.7.7/lib -lpython3.7m -lpthread -ldl -lcrypt -lncurses -lutil -lm 

Unhandled flag '-Wno-unused-result'
Unhandled flag '-Wsign-compare'
Unhandled flag '-Wall'
yes
---------------------------------------------------------------------------------
Testing pyembed configuration
==>
#define PYTHONDIR "/nix/store/9vmwacvb5yk0dk37ljp3lm7sk4d484wy-talloc-2.3.1-armv7l-unknown-linux-gnueabihf/lib/python3.7/site-packages"
#define PYTHONARCHDIR "/nix/store/9vmwacvb5yk0dk37ljp3lm7sk4d484wy-talloc-2.3.1-armv7l-unknown-linux-gnueabihf/lib/python3.7/site-packages"
#define HAVE_PYEMBED 1


#include <Python.h>
#ifdef __cplusplus
extern "C" {
#endif
	void Py_Initialize(void);
	void Py_Finalize(void);
#ifdef __cplusplus
}
#endif
int main(int argc, char **argv)
{
   (void)argc; (void)argv;
   Py_Initialize();
   Py_Finalize();
   return 0;
}

<==
[1/2] Compiling [32mbin/.conf_check_e31dcabadd947986d27cff2fef60f6d7/test.c[0m

['armv7l-unknown-linux-gnueabihf-gcc', '-MMD', '-D_GNU_SOURCE=1', '-D_XOPEN_SOURCE_EXTENDED=1', '-g', '-fwrapv', '-O3', '-I/nix/store/grz0f8gr880c1rff3fnxlll9bdiczy8z-python3-3.7.7/include/python3.7m', '-DNDEBUG', '../../test.c', '-c', '-o/build/talloc-2.3.1/bin/.conf_check_e31dcabadd947986d27cff2fef60f6d7/testbuild/default/test.c.1.o']
err: In file included from /nix/store/grz0f8gr880c1rff3fnxlll9bdiczy8z-python3-3.7.7/include/python3.7m/Python.h:63,
                 from ../../test.c:6:
/nix/store/grz0f8gr880c1rff3fnxlll9bdiczy8z-python3-3.7.7/include/python3.7m/pyport.h:699:2: error: #error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."
  699 | #error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."
      |  ^~~~~

from /build/talloc-2.3.1: Test does not build: Traceback (most recent call last):
  File "/build/talloc-2.3.1/third_party/waf/waflib/Configure.py", line 595, in run_build
    bld.compile()
  File "/build/talloc-2.3.1/third_party/waf/waflib/Build.py", line 355, in compile
    raise Errors.BuildError(self.producer.error)
waflib.Errors.BuildError: Build failed
 -> task in 'testprog' failed with exit status 1 (run with -v to display more information)

Could not build a python embedded interpreter
from /build/talloc-2.3.1: The configuration failed
---------------------------------------------------------------------------------
Testing pyembed configuration
==>
#define PYTHONDIR "/nix/store/9vmwacvb5yk0dk37ljp3lm7sk4d484wy-talloc-2.3.1-armv7l-unknown-linux-gnueabihf/lib/python3.7/site-packages"
#define PYTHONARCHDIR "/nix/store/9vmwacvb5yk0dk37ljp3lm7sk4d484wy-talloc-2.3.1-armv7l-unknown-linux-gnueabihf/lib/python3.7/site-packages"
/* #undef HAVE_PYEMBED */


#include <Python.h>
#ifdef __cplusplus
extern "C" {
#endif
	void Py_Initialize(void);
	void Py_Finalize(void);
#ifdef __cplusplus
}
#endif
int main(int argc, char **argv)
{
   (void)argc; (void)argv;
   Py_Initialize();
   Py_Finalize();
   return 0;
}

<==
[1/2] Compiling [32mbin/.conf_check_d1fed7471d6ac2da10deb855f2d4095e/test.c[0m

['armv7l-unknown-linux-gnueabihf-gcc', '-MMD', '-D_GNU_SOURCE=1', '-D_XOPEN_SOURCE_EXTENDED=1', '-g', '-fwrapv', '-O3', '-I/nix/store/grz0f8gr880c1rff3fnxlll9bdiczy8z-python3-3.7.7/include/python3.7m', '-DNDEBUG', '../../test.c', '-c', '-o/build/talloc-2.3.1/bin/.conf_check_d1fed7471d6ac2da10deb855f2d4095e/testbuild/default/test.c.1.o']
err: In file included from /nix/store/grz0f8gr880c1rff3fnxlll9bdiczy8z-python3-3.7.7/include/python3.7m/Python.h:63,
                 from ../../test.c:6:
/nix/store/grz0f8gr880c1rff3fnxlll9bdiczy8z-python3-3.7.7/include/python3.7m/pyport.h:699:2: error: #error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."
  699 | #error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."
      |  ^~~~~

from /build/talloc-2.3.1: Test does not build: Traceback (most recent call last):
  File "/build/talloc-2.3.1/third_party/waf/waflib/Configure.py", line 595, in run_build
    bld.compile()
  File "/build/talloc-2.3.1/third_party/waf/waflib/Build.py", line 355, in compile
    raise Errors.BuildError(self.producer.error)
waflib.Errors.BuildError: Build failed
 -> task in 'testprog' failed with exit status 1 (run with -v to display more information)

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "./buildtools/wafsamba/samba_waf18.py", line 176, in check
    ret = self.run_build(*k, **kw)
  File "/build/talloc-2.3.1/third_party/waf/waflib/Configure.py", line 317, in fun
    return f(*k, **kw)
  File "/build/talloc-2.3.1/third_party/waf/waflib/Configure.py", line 598, in run_build
    self.fatal(ret)
  File "/build/talloc-2.3.1/third_party/waf/waflib/Context.py", line 495, in fatal
    raise self.errors.ConfigurationError(msg, ex=ex)
waflib.Errors.ConfigurationError: Test does not build: Traceback (most recent call last):
  File "/build/talloc-2.3.1/third_party/waf/waflib/Configure.py", line 595, in run_build
    bld.compile()
  File "/build/talloc-2.3.1/third_party/waf/waflib/Build.py", line 355, in compile
    raise Errors.BuildError(self.producer.error)
waflib.Errors.BuildError: Build failed
 -> task in 'testprog' failed with exit status 1 (run with -v to display more information)

(complete log in /build/talloc-2.3.1/bin/config.log)

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/build/talloc-2.3.1/third_party/waf/waflib/Tools/python.py", line 361, in check_python_headers
    conf.test_pyembed(xx)
  File "./buildtools/wafsamba/samba_utils.py", line 66, in fun
    return f(*k, **kw)
  File "/build/talloc-2.3.1/third_party/waf/waflib/Tools/python.py", line 242, in test_pyembed
    features='%s %sprogram pyembed' % (mode, mode))
  File "./buildtools/wafsamba/samba_utils.py", line 66, in fun
    return f(*k, **kw)
  File "./buildtools/wafsamba/samba_waf18.py", line 182, in check
    self.fatal('The configuration failed')
  File "/build/talloc-2.3.1/third_party/waf/waflib/Context.py", line 495, in fatal
    raise self.errors.ConfigurationError(msg, ex=ex)
waflib.Errors.ConfigurationError: The configuration failed
(complete log in /build/talloc-2.3.1/bin/config.log)

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/build/talloc-2.3.1/third_party/waf/waflib/Configure.py", line 595, in run_build
    bld.compile()
  File "/build/talloc-2.3.1/third_party/waf/waflib/Build.py", line 355, in compile
    raise Errors.BuildError(self.producer.error)
waflib.Errors.BuildError: Build failed
 -> task in 'testprog' failed with exit status 1 (run with -v to display more information)

Could not build a python embedded interpreter
from /build/talloc-2.3.1: The configuration failed
```
Here's a samba [bug report](https://bugzilla.samba.org/show_bug.cgi?id=13846#c19) which looks like a very similar issue. Comment says, "Looks like the test tries to link against the host version of libpython3.7.a, instead of the target version."
