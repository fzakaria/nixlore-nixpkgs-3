From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python: python.withPackages interpreter cannot import setuptools
Date: Fri, 08 Dec 2017 02:11:05 +0000
Message-ID: <32431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32431
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Python interpreter created with:
``` nix
pkgs.buildEnv {
  name = "env";
  paths = [
    (pythonPackages.python.withPackages (ps: [ ps.setuptools ]))
  ];
}
```
cannot import ``setuptools`` (or ``pkg_resources``):
``` python
>>> import setuptools
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ImportError: No module named setuptools
```
### Steps to reproduce

Still works with [this commit](https://github.com/NixOS/nixpkgs-channels/commit/a30fa6d9a255288a4f8a1ca77a058bf650ed75ee):
``` nix
with import ((import <nixpkgs> {}).fetchFromGitHub {
  owner = "nixos";
  repo = "nixpkgs";
  rev = "a30fa6d9a255288a4f8a1ca77a058bf650ed75ee";
  sha256 = "03lqxjlbvd8fxxgf851mszzz79prqz5cc2z6zfic6d2mqhj8yyb1";
}) {};

pkgs.buildEnv {
  name = "env";
  paths = [
    (pythonPackages.python.withPackages (ps: [ ps.setuptools ]))
  ];
}
```
No longer after [the next merged commit](https://github.com/NixOS/nixpkgs-channels/commit/40851a4d26daabf1613c9a79e638aaf9f94b476c):
``` nix
with import ((import <nixpkgs> {}).fetchFromGitHub {
  owner = "nixos";
  repo = "nixpkgs";
  rev = "40851a4d26daabf1613c9a79e638aaf9f94b476c";
  sha256 = "0xdgbccypyxqasbwsm9hnyfvzz80y5qs9q8mi5khxz9cg9lycc75";
}) {};

pkgs.buildEnv {
  name = "env";
  paths = [
    (pythonPackages.python.withPackages (ps: [ ps.setuptools ]))
  ];
}
```
or with the current master
``` nix
with import ((import <nixpkgs> {}).fetchFromGitHub {                            
  owner = "nixos";                                                              
  repo = "nixpkgs";                                                             
  rev = "90bcfc78c3fcf1439ac7951861cfa266d1c6da1f";                             
  sha256 = "0piia62k9m1nizajmyy9iyjvmfp81ikcwglbxnx1p8qvbjbfcbri";              
}) {};                                                                          
                                                                                
pkgs.buildEnv {                                                                 
  name = "env";                                                                 
  paths = [                                                                     
    (pythonPackages.python.withPackages (ps: [ ps.setuptools ]))                
  ];                                                                            
}  
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32431
