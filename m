From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pycairo 1.10.0 cannot build
Date: Mon, 19 May 2014 09:43:30 +0000
Message-ID: <2693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2693
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note there's no python cairo job in hydra.
It seems like preConfigure ecc. are not called.
My nixpkgs is current (be17f7fef205437df3). Also python33Packages.pycairo builds fine.

```
$ nix-build -I . -A python3Packages.pycairo
these derivations will be built:
  /nix/store/gl31ic4h3apv9706i71l8my3dia6idqs-pycairo-1.10.0.drv
building path(s) `/nix/store/cpn8x93jw8ji4w36fp50q998s2hrixvv-pycairo-1.10.0'
building /nix/store/cpn8x93jw8ji4w36fp50q998s2hrixvv-pycairo-1.10.0
unpacking sources
unpacking source archive /nix/store/ivhs2kisknzb3p1kpmn1jadndyv6hyq2-pycairo-1.10.0.tar.bz2
source root is pycairo-1.10.0
patching sources
configuring
Setting top to                           : /tmp/nix-build-pycairo-1.10.0.drv-0/pycairo-1.10.0 
Setting out to                           : /tmp/nix-build-pycairo-1.10.0.drv-0/pycairo-1.10.0/build_directory 
Checking for 'gcc' (c compiler)          : ok 
Checking for program python              : not found 
could not find a python executable, setting to sys.executable '/nix/store/b3x0y9k16rrfjgp1p2db185k1lm3vkiq-python3-3.4.0/bin/python3.4m'
Checking for python version              : (3, 4, 0, 'final', 0) 
Checking for library python3.4 in LIBPATH_PYEMBED : not found 
Checking for library python3.4 in LIBDIR          : not found 
Checking for library python3.4 in python_LIBPL    : not found 
Checking for library python3.4 in $prefix/libs    : not found 
Checking for library python3.4m in LIBPATH_PYEMBED : yes 
Checking for program python3.4-config              : /nix/store/b3x0y9k16rrfjgp1p2db185k1lm3vkiq-python3-3.4.0/bin/python3.4-config 
command ['/nix/store/b3x0y9k16rrfjgp1p2db185k1lm3vkiq-python3-3.4.0/bin/python3.4m', '/nix/store/b3x0y9k16rrfjgp1p2db185k1lm3vkiq-python3-3.4.0/bin/python3.4-config', '--includes'] returned 1
  ./options()
  ./configure()
builder for `/nix/store/gl31ic4h3apv9706i71l8my3dia6idqs-pycairo-1.10.0.drv' failed with exit code 1
error: build of `/nix/store/gl31ic4h3apv9706i71l8my3dia6idqs-pycairo-1.10.0.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2693
