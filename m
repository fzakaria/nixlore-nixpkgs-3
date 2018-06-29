From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to use boost with python 3?
Date: Fri, 29 Jun 2018 22:54:40 +0000
Message-ID: <42791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42791
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to upgrade the `ceph` package to use Python 3 instead of 2 (it's compatible with both).

Ceph uses `boost::python`.

So I tried to tell boost to build against python 3 in ceph's build:

```nix
buildInputs = [
  # ...
  #boost # uses python2
  (boost.override { python = pkgs.python3; })
  # ...
];
```

That didn't work well though, ceph complained:

```
-- Found PythonInterp: /nix/store/ql9052zdcpx0a74d5g85d2qrnjw0hxmz-python3-3.6.5/bin/python (found suitable version "3.6.5", minimum required is "2.7") 
-- Found PythonLibs: /nix/store/ql9052zdcpx0a74d5g85d2qrnjw0hxmz-python3-3.6.5/lib/libpython3.6m.so (found suitable version "3.6.5", minimum required is "2.7") 
-- Found ZLIB: /nix/store/r43dk927l97n78rff7hnvsq49f3szkg6-zlib-1.2.11/lib/libz.so (found version "1.2.11") 
CMake Error at /nix/store/lcngbj8ahy4f4kl68az8bxjvl5sa2k1q-cmake-3.10.2/share/cmake-3.10/Modules/FindBoost.cmake:1960 (message):
  Unable to find the requested Boost libraries.

  Boost version: 1.66.0

  Boost include path:
  /nix/store/jnf1ij8lfrfc9gf7xb709ha4bb4s4jxs-boost-1.66_0-dev/include

  Could not find the following Boost libraries:

          boost_python

  Some (but not all) of the required Boost libraries were found.  You may
  need to install these additional Boost libraries.  Alternatively, set
  BOOST_LIBRARYDIR to the directory containing Boost libraries or BOOST_ROOT
  to the location of Boost.
Call Stack (most recent call first):
  CMakeLists.txt:608 (find_package)
```

How does one correctly provide `boost::python` with python 3?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42791
