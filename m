From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python.buildEnv doesn't work with multiple outputs
Date: Mon, 20 Nov 2017 11:01:32 +0000
Message-ID: <31857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31857
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A http://sscce.org/:
```
$ nix-build -E 'with (import <nixpkgs> {}); python2.buildEnv.override { extraLibs = [ python2Packages.requests_toolbelt ]; }'     
...
building path(s) ‘/nix/store/pxma89rj5wf3p1lry578vxhhd8576410-python-2.7.14-env’
created 721 symlinks in user environment                                                                                          /nix/store/pxma89rj5wf3p1lry578vxhhd8576410-python-2.7.14-env

$ PYTHONPATH=/nix/store/pxma89rj5wf3p1lry578vxhhd8576410-python-2.7.14-env/lib/python2.7/site-packages/ python2 -c "import requests"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ImportError: No module named requests
```
It works when requests is a direct dependency, but not when it's propagated.

I suspect it's multiple outputs fault:
```
$ nix-build -A pythonPackages.requests.all '<nixpkgs>'
/nix/store/xkj1nsa1wf6jzqgay5f7dsw523qzilag-python2.7-requests-2.18.4
/nix/store/bqk409lykpcsygh285ff8bfcmzyyvvq2-python2.7-requests-2.18.4-dev
```
```
$ nixos-version 
17.09.2023.57554d5ece (Hummingbird)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31857
