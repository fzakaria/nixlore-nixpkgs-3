From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't nix-shell into Python derivations.
Date: Fri, 13 Jun 2014 06:43:44 +0000
Message-ID: <2926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2926
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.3 and 3.4 complain about python not being installed.

Python 2.7 complains about missing setup.py

```
[shana@lenalee:/tmp]$ nix-shell ~/programming/nixpkgs -A python33Packages.pip --pure
The program ‘python’ is currently not installed. You can install it by typing:
  nix-env -i python

[shana@lenalee:/tmp]$ nix-shell ~/programming/nixpkgs -A python34Packages.pip --pure
The program ‘python’ is currently not installed. You can install it by typing:
  nix-env -i python

[shana@lenalee:/tmp]$ nix-shell ~/programming/nixpkgs -A python27Packages.pip --pure
python: can't open file 'setup.py': [Errno 2] No such file or directory
```

This is the case for pretty much any Python package I tried.

Not sure if this is what the ‘nix-shell usage’ point at #1819 is.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2926
