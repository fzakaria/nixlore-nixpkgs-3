From: "husnoo" <husnoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cartopy cannot find geos library
Date: Mon, 10 Apr 2017 21:16:58 +0000
Message-ID: <24805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24805
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Following this: http://nixos.org/nixpkgs/manual/#handling-dependencies, `propagatedBuildInputs` should link in run time dependencies.

### Steps to reproduce
default.nix:
```
with import <nixpkgs> {};

(let cartopy = pkgs.pythonPackages.buildPythonPackage rec{
  name = "cartopy-${version}";
  version = "";

  src = pkgs.fetchurl{
  url = "mirror://pypi/c/cartopy/cartopy-0.11.0.tar.gz";
    sha256 = "85eb55d6ce16be5f7e745fcc2870b3fa7450db3a77899daade8b18711532be45";
  };
  doCheck = false;
  
  propagatedBuildInputs =  [ gcc pkgs.geos proj pythonPackages.numpy  pythonPackages.cffi pythonPackages.cython];
};
in python.buildEnv.override {
  extraLibs = [
    cartopy
    pkgs.geos
    proj
];
  ignoreCollisions = true;
}).env
```
Running it:
```
$ nix-shell
[nix-shell:~/]$ python
Python 2.7.13 (default, Dec 17 2016, 20:05:07) 
[GCC 5.4.0] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> import cartopy
Failed `CDLL(libgeos_c.so.1)`
>>> 
>>> 
[nix-shell:~/]$ LD_LIBRARY_PATH=/nix/store/6ln1621k5rmnvc92dmcyf18614py37va-geos-3.6.1/lib/ python
Python 2.7.13 (default, Dec 17 2016, 20:05:07) 
[GCC 5.4.0] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> import cartopy
>>> 
```
## Technical details
```
[nix-shell:~/]$ nixos-version
17.03.git.ac3cae0 (Gorilla)

[nix-shell:~/]$ nix-env --version
nix-env (Nix) 1.11.8

[nix-shell:~/]$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03.git.ac3cae0631"

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24805
