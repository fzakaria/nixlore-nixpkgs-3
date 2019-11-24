From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pynac: switch to python3
Date: Sun, 24 Nov 2019 20:36:07 +0000
Message-ID: <73722.c557925440@nixpkgs.nixlore.dev>
In-Reply-To: <73722@nixpkgs.nixlore.dev>
References: <73722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73722#issuecomment-557925440
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look at the `config.log`. Turns out it actually failed because it was missing `ncurses`:
```
configure:4869: checking consistency of all components of python development environment
configure:4895: gcc -o conftest -g -O2  -I/nix/store/zdh16dcvjw99ybam59zd2ijb6bx138j0-python3-3.7.5/include/python3.7m  conftest.c  -L/nix/store/zdh16dcvjw99ybam59zd2ijb6bx138j0-python3-3.7.5/lib -lpython3.7m -Xlinker -export-dynamic -lpthread -ldl -lcrypt -lncurses -lutil -lm >&5
/nix/store/cg0k49h66nkdqx6ccwnqr0i4q0fnfznc-binutils-2.31.1/bin/ld: cannot find -lncurses
collect2: error: ld returned 1 exit status
configure:4895: $? = 1
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME "pynac"
| #define PACKAGE_TARNAME "pynac"
| #define PACKAGE_VERSION "0.7.26"
| #define PACKAGE_STRING "pynac 0.7.26"
| #define PACKAGE_BUGREPORT "<pynac-devel@googlegroups.com>"
| #define PACKAGE_URL ""
| #define PACKAGE "pynac"
| #define VERSION "0.7.26"
| #define HAVE_PYTHON "3.7"
| /* end confdefs.h.  */
| 
| 		#include <Python.h>
| int
| main ()
| {
| Py_Initialize();
|   ;
|   return 0;
| }
| 
configure:4912: result: no
configure:4916: error: in `/run/user/1000/tmp.o3V1EhrbOJ/source':
configure:4918: error: 
  Could not link test program to Python. Maybe the main Python library has been
  installed in some non-standard library path. If so, pass it to configure,
  via the LDFLAGS environment variable.
  Example: ./configure LDFLAGS="-L/usr/non-standard-path/python/lib"
  ============================================================================
   ERROR!
   You probably have to install the development version of the Python package
   for your distribution.  The exact name of this package varies among them.
  ============================================================================
```
Adding it to the `buildInputs` fixes the issue. I'll include the pynac python3 switch with the sage switch in https://github.com/NixOS/nixpkgs/pull/70474.

Curious that it worked without the `ncurses` dep in python2 though. Should `ncurses` maybe be propagated from `python3`?
