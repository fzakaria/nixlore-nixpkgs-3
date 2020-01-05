From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyxattr does not build
Date: Sun, 05 Jan 2020 12:14:43 +0000
Message-ID: <76979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76979
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6db132ccb202b8de991ce69ecb21c3376717bfcc by @FRidh broke the build of `python2Packages.pyxattr`, which in turn broke `bup`, which is a dependency of `git-annex`:

~~~
$ nix-build --no-out-link -A python2Packages.pyxattr
these derivations will be built:
  /nix/store/caqgcfpa2k378c4ik5l8naqgrq1nqrmm-python2.7-pyxattr-0.7.1.drv
building '/nix/store/caqgcfpa2k378c4ik5l8naqgrq1nqrmm-python2.7-pyxattr-0.7.1.drv'...
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
unpacking sources
unpacking source archive /nix/store/6mllk0p7qnspvcq170bv5mlsfn0w5d8d-pyxattr-0.7.1.tar.gz
source root is pyxattr-0.7.1
setting SOURCE_DATE_EPOCH to timestamp 1574739469 of file pyxattr-0.7.1/setup.cfg
patching sources
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_ext
building 'xattr' extension
creating build
creating build/temp.linux-x86_64-2.7
gcc -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -D_XATTR_VERSION="0.7.1" -D_XATTR_AUTHOR="Iustin Pop" -D_XATTR_EMAIL="iustin@k1024.org" -I/nix/store/myd0fnd4l180f6v71mpv3637i7paqjw0-python-2.7.17/include/python2.7 -c xattr.c -o build/temp.linux-x86_64-2.7/xattr.o -Wall -Werror -Wsign-compare
xattr.c: In function ‘convert_obj’:
xattr.c:144:8: error: implicit declaration of function ‘PyUnicode_FSConverter’; did you mean ‘PyUnicode_Concat’? [-Werror=implicit-function-declaration]
  144 |     if(PyUnicode_FSConverter(myobj, &(tgt->tmp))) {
      |        ^~~~~~~~~~~~~~~~~~~~~
      |        PyUnicode_Concat
xattr.c: At top level:
xattr.c:1178:15: error: variable ‘xattrmodule’ has initializer but incomplete type
 1178 | static struct PyModuleDef xattrmodule = {
      |               ^~~~~~~~~~~
xattr.c:1179:5: error: ‘PyModuleDef_HEAD_INIT’ undeclared here (not in a function)
 1179 |     PyModuleDef_HEAD_INIT,
      |     ^~~~~~~~~~~~~~~~~~~~~
xattr.c:1179:5: error: excess elements in struct initializer [-Werror]
xattr.c:1179:5: note: (near initialization for ‘xattrmodule’)
[...]
cc1: all warnings being treated as errors
error: command 'gcc' failed with exit status 1
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76979
