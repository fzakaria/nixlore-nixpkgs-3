From: "elasticdog" <elasticdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.gdal broken on x86_64-darwin
Date: Thu, 01 Sep 2016 17:29:10 +0000
Message-ID: <18194.c244151538@nixpkgs.nixlore.dev>
In-Reply-To: <18194@nixpkgs.nixlore.dev>
References: <18194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18194#issuecomment-244151538
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building gdal eventually failed:
```
building 'osgeo._gdal' extension
creating build/temp.macosx-10.7-x86_64-2.7
creating build/temp.macosx-10.7-x86_64-2.7/extensions
clang -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -O0 -Wall -Wdeclaration-after-statement -Wextra -Winit-self -Wunused-parameter -Wmissing-prototypes -Wmissing-declarations -Wformat -Werror=format-secur
ity -Wno-format-nonliteral -Wshorten-64-to-32 -Wshadow -Werror=vla -Wdeclaration-after-statement -Wnull-dereference -Wno-error=unused-command-line-argument-hard-error-in-future -I../../port -I../../gcore -I..
/../alg -I../../ogr/ -I../../ogr/ogrsf_frmts -I../../gnm -I../../apps -I/nix/store/27w9z2z9idgz6g52kfhndhd5s329svhj-python-2.7.12/include/python2.7 -I/nix/store/6zkl0d2gsz7ia45w1q1m7xagg27zww31-python2.7-nump
y-1.11.1/lib/python2.7/site-packages/numpy/core/include -I/private/var/folders/dh/d4h25vhs6pv71k49_7ywltjw0000gn/T/nix-build-python2.7-gdal-2.1.1.drv-0/gdal-2.1.1/include -c extensions/gdal_wrap.cpp -o build/
temp.macosx-10.7-x86_64-2.7/extensions/gdal_wrap.o
clang-3.7: warning: argument unused during compilation: '-fno-strict-overflow'
warning: unknown warning option '-Werror=unused-command-line-argument-hard-error-in-future'; did you mean '-Werror=unused-command-line-argument'? [-Wunknown-warning-option]
extensions/gdal_wrap.cpp:2440:65: warning: declaration shadows a local variable [-Wshadow]
SWIG_Python_NewShadowInstance(SwigPyClientData *data, PyObject *swig_this)
                                                                ^
extensions/gdal_wrap.cpp:2181:18: note: previous declaration is here
static PyObject *swig_this = NULL;
                 ^
extensions/gdal_wrap.cpp:2515:51: warning: declaration shadows a local variable [-Wshadow]
SWIG_Python_SetSwigThis(PyObject *inst, PyObject *swig_this)
                                                  ^
extensions/gdal_wrap.cpp:2181:18: note: previous declaration is here
static PyObject *swig_this = NULL;
                 ^
extensions/gdal_wrap.cpp:3017:10: fatal error: 'stdexcept' file not found
#include <stdexcept>
         ^
3 warnings and 1 error generated.
error: command 'clang' failed with exit status 1
make[2]: *** [GNUmakefile:76: build] Error 1
make[2]: Leaving directory '/private/var/folders/dh/d4h25vhs6pv71k49_7ywltjw0000gn/T/nix-build-python2.7-gdal-2.1.1.drv-0/gdal-2.1.1/swig/python'
make[1]: *** [GNUmakefile:30: build] Error 2
make[1]: Leaving directory '/private/var/folders/dh/d4h25vhs6pv71k49_7ywltjw0000gn/T/nix-build-python2.7-gdal-2.1.1.drv-0/gdal-2.1.1/swig'
make: *** [GNUmakefile:104: swig-modules] Error 2
builder for ‘/nix/store/xw203cschbkqm6g0278yqp4ln1dgcp73-python2.7-gdal-2.1.1.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/2m8inss6gk5nagvdps7am95fpmgn3jl7-1.10-gis-libs.template.patch.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/64jxd1j3ghwvp730wypggfn2isg60wa8-python2.7-pep8-1.7.0’
cannot build derivation ‘/nix/store/dg21bp10qkpy2kzqhv4b5vi31zz7k8jx-python2.7-Django-1.10.drv’: 1 dependencies couldn't be built
killing process 1347
cannot build derivation ‘/nix/store/mcrz328imcsy9zcdj1q5xp4fdzrcj3dc-python2.7-hypothesis-1.14.0.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/idfkk84vjwvlcx359q4p1skhg4h8bksz-python2.7-pretend-1.0.8’
killing process 1349
cannot build derivation ‘/nix/store/wr1kywrlcamb13nhycqapzbfy5743f47-python2.7-cryptography-1.5.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/zm0icyi8b5nzq2wvlgdxnnkv9jc69j66-python2.7-singledispatch-3.4.0.3’
cannot build derivation ‘/nix/store/6n1wviz2y0v8lbv85g632fkw2cyc702b-python2.7-paramiko-2.0.2.drv’: 1 dependencies couldn't be built
killing process 1351
cannot build derivation ‘/nix/store/7iqcjl28296hwhgx80mn02y0dhvqk1wn-python2.7-ansible-2.1.1.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/7iqcjl28296hwhgx80mn02y0dhvqk1wn-python2.7-ansible-2.1.1.0.drv’ failed
```
