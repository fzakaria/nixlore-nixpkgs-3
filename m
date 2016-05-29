From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python: add python.withPackages function
Date: Sun, 29 May 2016 13:28:25 +0000
Message-ID: <15804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15804
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this with all python versions in nixpkgs (except python 2.6, because I haven't found a package that builds with it), it works like this:
```
nix-build -E 'with (import <nixpkgs> {}); python35.withPackages (ps: [ps.dbus])' 
```
Then there is a `result/bin/python3` executable that knows about the `dbus` python package.

A problem with this implementation is that the following code won't work:
```
customPython = python3.override { .... };
wrapped = customPython.withPackages (ps: []) # here, ps will by python3Packages using python3, not customPython, to build packages.
```
Instead, you have to use this:
```
customPython = python3.override { ...; pythonPackages = customPythonPackages; };
customPythonPackages = python3Packages.override { python = customPython; self = customPythonPackages; };
wrapped = customPython.withPackages (ps: [...]);
```
Solving this requires either duplicating the code from `all-packages.nix` for `pythonXXPackages` or moving that code to the interpreters' default.nix file and then have something like:
```
python35Packages = python35.packages
```
in all-packages.nix. Since I'm not very involved in python packaging, I'm not sure what the best way to proceed is here.

Fixes #15801

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15804
base-commit: 586dd54199bab702dfee73af2ac6a020f14dfcd6
