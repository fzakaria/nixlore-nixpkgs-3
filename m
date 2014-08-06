From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add missing runtime dependency for python-stevedore
Date: Wed, 06 Aug 2014 14:19:56 +0000
Message-ID: <3478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3478
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_pythonPackages.stevedore_ has a run time dependency on _pythonPackages.setuptools_. This pull request fixes this issue.

current state:
```
[jascha@loshi:~/git/nixpkgs]$ nix-shell -p pythonPackages.python pythonPackages.stevedore

[nix-shell:~/git/nixpkgs]$ python -c "import stevedore"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/f2mm3m01j39f9scai9fhgk8hjxd5ga4k-python2.7-stevedore-0.15/lib/python2.7/site-packages/stevedore/__init__.py", line 11, in <module>
    from .extension import ExtensionManager
  File "/nix/store/f2mm3m01j39f9scai9fhgk8hjxd5ga4k-python2.7-stevedore-0.15/lib/python2.7/site-packages/stevedore/extension.py", line 4, in <module>
    import pkg_resources
ImportError: No module named pkg_resources
```
after this fix:
```
[jascha@loshi:~/git/nixpkgs]$ nix-shell -I nixpkgs=$HOME/git/nixpkgs -p pythonPackages.python pythonPackages.stevedore

[nix-shell:~/git/nixpkgs]$ python -c "import stevedore"
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3478
base-commit: 2b9ea7fd906b759115b76d7e0f08b92f1b316dbf
