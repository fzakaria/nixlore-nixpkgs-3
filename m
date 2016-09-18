From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python distutils does not use C++ compiler on darwin
Date: Sun, 18 Sep 2016 14:31:10 +0000
Message-ID: <18729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18729
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to build a C++ python extension using distutils, distutils does not pick `clang++`, but `clang` instead. This leads to standard library headers not being found.
This is the root cause for at least the following darwin issues:

gdal: #18194 cython: #18067
### Steps to reproduce

hellomodule.cpp
``` c++
#include <iostream>

using namespace std;

void say_hello(const char* name) {
    cout << "Hello " <<  name << "!\n";
}

#include <boost/python/module.hpp>
#include <boost/python/def.hpp>
using namespace boost::python;

BOOST_PYTHON_MODULE(hello)
{
    def("say_hello", say_hello);
}
```
setup.py
``` python
#!/usr/bin/env python

from distutils.core import setup
from distutils.extension import Extension

setup(name="PackageName",
    ext_modules=[
        Extension("hello", ["hellomodule.cpp"],
        libraries = ["boost_python"])
    ])
```
Trying to build using
``` bash
nix-shell -p python boost --pure --run "python setup.py build"
```
leads to the following output:
``` bash
clang -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -I/nix/store/bvk92ny4jbrvmll185h83pxnjkn4q7z4-python-2.7.12/include/python2.7 -c hellomodule.cpp -o build/temp.macosx-10.7-x86_64-2.7/hellomodule.o
clang-3.7: warning: argument unused during compilation: '-fno-strict-overflow'
hellomodule.cpp:1:10: fatal error: 'iostream' file not found
#include <iostream>
         ^
1 error generated.
error: command 'clang' failed with exit status 1
```
## Technical details
- System: OS X 10.11
- Nix version: nix-env (Nix) 1.12pre4523_3b81b26
- Nixpkgs version: "17.03pre91280.b32252d"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18729
