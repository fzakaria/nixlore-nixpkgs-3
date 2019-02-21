From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyopencl: fix build
Date: Thu, 21 Feb 2019 10:59:53 +0000
Message-ID: <56082.c465956667@nixpkgs.nixlore.dev>
In-Reply-To: <56082@nixpkgs.nixlore.dev>
References: <56082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56082#issuecomment-465956667
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIthout `pkgs.pybind11` as build input the compilation fails with the following errors, so I'm not sure if the Python version will work:
```
gcc -Wno-unused-result -Wsign-compare -fwrapv -Wall -O3 -DNDEBUG -fPIC -DPYGPU_PACKAGE=pyopencl -DPYGPU_PYOPENCL=1 -Ipybind11/include -I/nix/store/6la3fblc497pacyy0vxhnjq1l1wlb5w7-python3-3.7.2/include/python3.7m -I/build/tmp.aabYVn0RAS/.local/include/python3.7m -I/nix/store/rirgscxdd9r8kgady8ilgpv6r7yvk388-python3.7-numpy-1.16.0/lib/python3.7/site-packages/numpy/core/include -I/nix/store/rirgscxdd9r8kgady8ilgpv6r7yvk388-python3.7-numpy-1.16.0/lib/python3.7/site-packages/numpy/core/include -I/nix/store/6la3fblc497pacyy0vxhnjq1l1wlb5w7-python3-3.7.2/include/python3.7m -c src/wrap_constants.cpp -o build/temp.linux-x86_64-3.7/src/wrap_constants.o -fvisibility=hidden -DVERSION_INFO="2018.2.2" -std=c++14 -fvisibility=hidden
In file included from src/wrap_cl.hpp:86:0,
                 from src/wrap_constants.cpp:27:
src/wrap_helpers.hpp:31:10: fatal error: pybind11/pybind11.h: No such file or directory
 #include <pybind11/pybind11.h>
          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
error: command 'gcc' failed with exit status 1
builder for '/nix/store/289qbw2j1a2n2a7b4cpbfl2r4hxln6y8-python3.7-pyopencl-2018.2.2.drv' failed with exit code 1
```
If I get this right, we want to patch the `pybind11` reference away from `setup_requires` and only use `pkgs.pybind11` for compilation?
