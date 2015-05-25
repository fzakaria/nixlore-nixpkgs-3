From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mod_python: Avoid that git is called to generate a version
Date: Mon, 25 May 2015 16:28:41 +0000
Message-ID: <7988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7988
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This failed when building mod_python and resulted in a broken
value being included in the file "version.py".

I faced this problem in my error log of apache when trying to make use of mod_python:
```
Traceback (most recent call last):
  File "/nix/store/nblpw4xyl7zfl1pa7265lgrdwb856njq-mod_python-3.5.0/lib/python2.7/site-packages/mod_python/__init__.py", line 25, in <module>
    from . import version
  File "/nix/store/nblpw4xyl7zfl1pa7265lgrdwb856njq-mod_python-3.5.0/lib/python2.7/site-packages/mod_python/version.py", line 3
    version = "./version.sh: line 8: git: command not found
                                                          ^
SyntaxError: EOL while scanning string literal
```
Found out that a file `dist/version.sh` includes the broken output from a call to `git`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7988
base-commit: d7de6dad5fc4de83ca4c8fac93bd1a0243c45f71
