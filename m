From: "geck333" <geck333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem when trying to package nuitka
Date: Fri, 05 Aug 2016 09:33:39 +0000
Message-ID: <17529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17529
X-GitHub-Login: geck333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I got a problem trying to package [nuitka python compiler](http://www.nuitka.net) with python27Packages.buildPythonApplication.
I wrote appropriate shell.nix file (see below), and when i execuite "nuitka" command from nix-shell, it shows help, everything seems to be ok. But when i try to compile any python file, i see this error:

> [nix-shell:~/projects/test_project]$ nuitka test.py
> /nix/store/13rkxv7rzmy1bkr1f6wsxiy2njxybgga-python-2.7.11/bin/python2.7: can't open file 'nuitka': [Errno 2] No such file or directory
### Steps to reproduce

1). create nix file with this content:

```
nuitka = pkgs.python27Packages.buildPythonApplication rec{
      version = "0.5.20";
      name = "Nuitka-${version}";
      src = pkgs.fetchurl {
        url = "https://pypi.python.org/packages/source/N/Nuitka/${name}.tar.gz";
        md5 = "b79beab5943d2b644b97e1439c873ecc";
        };
      doCheck = false;
  };
```

2). enter nix-shell
3). execute nuitka on any existing python file:

```
nuitka test.py
```

it will produce this error:

> [nix-shell:~/projects/test_project]$ nuitka test.py
> /nix/store/13rkxv7rzmy1bkr1f6wsxiy2njxybgga-python-2.7.11/bin/python2.7: can't open file 'nuitka': [Errno 2] No such file or directory
## Technical details
- System: Ubuntu 14.04.4 LTS
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre79463.d88ae10

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17529
