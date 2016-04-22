From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] matrix-synapse: update 0.12.0 -> 0.14.0
Date: Fri, 22 Apr 2016 23:54:21 +0000
Message-ID: <14908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14908
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Fairly straightforward update. Built locally, it works fine.

`nox-review` doesn't work on my machine for some reason. The crashlog :
```
Traceback (most recent call last):
  File "/nix/store/1y87wzwfp3qrmqjqxbksbb3mczsrnmwx-python2.7-enum34-1.0.4/lib/python2.7/site-packages/enum/__init__.py", line 371, in __getattr__
    return cls._member_map_[name]
KeyError: '_convert'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/nqnyhhx54qmr8af5d5kb2318x46p5mc3-nox-0.0.2/bin/.nox-review-wrapped", line 8, in <module>
    from nox.review import cli
  File "/nix/store/nqnyhhx54qmr8af5d5kb2318x46p5mc3-nox-0.0.2/lib/python3.4/site-packages/nox/review.py", line 7, in <module>
    import requests
  File "/nix/store/2f3b8ypd8zhlxm0m4v1zabs0rjcn5ngk-python3.4-requests-2.9.1/lib/python3.4/site-packages/requests/__init__.py", line 53, in <module>
    from .packages.urllib3.contrib import pyopenssl
  File "/nix/store/2f3b8ypd8zhlxm0m4v1zabs0rjcn5ngk-python3.4-requests-2.9.1/lib/python3.4/site-packages/requests/packages/__init__.py", line 27, in <module>
    from . import urllib3
  File "/nix/store/2f3b8ypd8zhlxm0m4v1zabs0rjcn5ngk-python3.4-requests-2.9.1/lib/python3.4/site-packages/requests/packages/urllib3/__init__.py", line 8, in <module>
    from .connectionpool import (
  File "/nix/store/2f3b8ypd8zhlxm0m4v1zabs0rjcn5ngk-python3.4-requests-2.9.1/lib/python3.4/site-packages/requests/packages/urllib3/connectionpool.py", line 7, in <module>
    from socket import error as SocketError, timeout as SocketTimeout
  File "/nix/store/b0hgwz9rd7yxhvg1sysahl5x9rx80bjp-python3-3.4.4/lib/python3.4/socket.py", line 72, in <module>
    IntEnum._convert(
  File "/nix/store/1y87wzwfp3qrmqjqxbksbb3mczsrnmwx-python2.7-enum34-1.0.4/lib/python2.7/site-packages/enum/__init__.py", line 373, in __getattr__
    raise AttributeError(name)
AttributeError: _convert
```
I don't know if this is related to my changes though.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14908
base-commit: ae0a64cf2c04b45fcf135e27be114debfbfe902d
