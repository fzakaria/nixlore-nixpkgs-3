From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.pykeepass: doesn't build on master
Date: Fri, 01 Mar 2019 23:46:47 +0000
Message-ID: <56612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56612
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The package doesn't build.

### Steps to reproduce
Run:
```
$ nix-build -A pythonPackages.pykeepass
...
installing
/build/pykeepass-3.0.3/dist /build/pykeepass-3.0.3
DEPRECATION: Python 2.7 will reach the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 won't be maintained after that date. A future version of pip will drop support for Python 2.7.
Processing ./pykeepass-3.0.3-py2-none-any.whl
Requirement already satisfied: lxml in /nix/store/8mhziwf7vpmnk013zqs68jhmpk58iih5-python2.7-lxml-4.3.1/lib/python2.7/site-packages (from pykeepass==3.0.3) (4.3.1)
Requirement already satisfied: construct in /nix/store/pv8pyazg28w9d2p4snfq4mwf3kzg0q0z-python2.7-construct-2.9.45/lib/python2.7/site-packages (from pykeepass==3.0.3) (2.9.45)
Requirement already satisfied: pycryptodome in /nix/store/pz0b5hrdbgnfcfyvdr065vfsnj48cllz-python2.7-pycryptodome-3.7.3/lib/python2.7/site-packages (from pykeepass==3.0.3) (3.7.3)
Requirement already satisfied: argon2-cffi in /nix/store/q1jhvxiw14byyzfymb08slln2hklm38y-python2.7-argon2_cffi-19.1.0/lib/python2.7/site-packages (from pykeepass==3.0.3) (19.1.0)
Collecting future (from pykeepass==3.0.3)
  Could not find a version that satisfies the requirement future (from pykeepass==3.0.3) (from versions: )
No matching distribution found for future (from pykeepass==3.0.3)
builder for '/nix/store/0lmk460gikyvlsvnjmapzq6c9sm3p4gp-python2.7-pykeepass-3.0.3.drv' failed with exit code 1
error: build of '/nix/store/0lmk460gikyvlsvnjmapzq6c9sm3p4gp-python2.7-pykeepass-3.0.3.drv' failed
```


## Technical details
Broken since commit: https://github.com/NixOS/nixpkgs/commit/9cdb255a87815433609859a95eb9a0ae08b84c71

nixpkgs @ 9edb85130841e0e3b18f68564b68398a343cd230

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56612
