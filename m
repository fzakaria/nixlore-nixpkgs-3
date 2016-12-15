From: "TvoroG" <TvoroG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.virtualenvwrapper is broken
Date: Thu, 15 Dec 2016 07:29:00 +0000
Message-ID: <21168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21168
X-GitHub-Login: TvoroG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Cannot install python27Packages.virtualenvwrapper nor python35Packages.virtualenvwrapper.

### Steps to reproduce
`nix-env -iA nixos.python35Packages.virtualenvwrapper`

## Technical details
Output:
```
$ nix-env -iA nixos.python27Packages.virtualenvwrapper
installing ‘python2.7-virtualenvwrapper-4.3’
these derivations will be built:
  /nix/store/3p1gvp6b2pf9nahps4xfg5iimcg3f7ld-python2.7-virtualenvwrapper-4.3.drv
building path(s) ‘/nix/store/d3nmflhg8jddsr47wkly8wyw1nlh64g9-python2.7-virtualenvwrapper-4.3’
unpacking sources
unpacking source archive /nix/store/nq4838rg3dbv2bls8wga91cjrm5x7vx4-virtualenvwrapper-4.3.tar.gz
source root is virtualenvwrapper-4.3
setting SOURCE_DATE_EPOCH to timestamp 1401546207 of file virtualenvwrapper-4.3/setup.cfg
patching sources
configuring
building
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/virtualenvwrapper
copying virtualenvwrapper/user_scripts.py -> build/lib/virtualenvwrapper
copying virtualenvwrapper/__init__.py -> build/lib/virtualenvwrapper
copying virtualenvwrapper/hook_loader.py -> build/lib/virtualenvwrapper
copying virtualenvwrapper/project.py -> build/lib/virtualenvwrapper
running egg_info
writing requirements to virtualenvwrapper.egg-info/requires.txt
writing virtualenvwrapper.egg-info/PKG-INFO
writing namespace_packages to virtualenvwrapper.egg-info/namespace_packages.txt
writing top-level names to virtualenvwrapper.egg-info/top_level.txt
writing dependency_links to virtualenvwrapper.egg-info/dependency_links.txt
writing entry points to virtualenvwrapper.egg-info/entry_points.txt
[pbr] Reusing existing SOURCES.txt
running build_scripts
creating build/scripts-2.7
copying virtualenvwrapper.sh -> build/scripts-2.7
copying virtualenvwrapper_lazy.sh -> build/scripts-2.7
changing mode of build/scripts-2.7/virtualenvwrapper.sh from 644 to 755
changing mode of build/scripts-2.7/virtualenvwrapper_lazy.sh from 644 to 755
installing to build/bdist.linux-x86_64/wheel
running install
[pbr] Generating AUTHORS
[pbr] AUTHORS complete (0.0s)
running install_lib
copying virtualenvwrapper/user_scripts.py -> build/bdist.linux-x86_64/wheel/virtualenvwrapper
Skipping installation of build/bdist.linux-x86_64/wheel/virtualenvwrapper/__init__.py (namespace package)
copying virtualenvwrapper/hook_loader.py -> build/bdist.linux-x86_64/wheel/virtualenvwrapper
copying virtualenvwrapper/project.py -> build/bdist.linux-x86_64/wheel/virtualenvwrapper
running install_egg_info
Copying virtualenvwrapper.egg-info to build/bdist.linux-x86_64/wheel/virtualenvwrapper-4.3-py2.7.egg-info
Installing build/bdist.linux-x86_64/wheel/virtualenvwrapper-4.3-py2.7-nspkg.pth
running install_scripts
creating build/bdist.linux-x86_64/wheel/virtualenvwrapper-4.3.data
creating build/bdist.linux-x86_64/wheel/virtualenvwrapper-4.3.data/scripts
copying build/scripts-2.7/virtualenvwrapper.sh -> build/bdist.linux-x86_64/wheel/virtualenvwrapper-4.3.data/scripts
copying build/scripts-2.7/virtualenvwrapper_lazy.sh -> build/bdist.linux-x86_64/wheel/virtualenvwrapper-4.3.data/scripts
changing mode of build/bdist.linux-x86_64/wheel/virtualenvwrapper-4.3.data/scripts/virtualenvwrapper.sh to 755
changing mode of build/bdist.linux-x86_64/wheel/virtualenvwrapper-4.3.data/scripts/virtualenvwrapper_lazy.sh to 755
creating build/bdist.linux-x86_64/wheel/virtualenvwrapper-4.3.dist-info/WHEEL
installing
~/virtualenvwrapper-4.3/dist ~/virtualenvwrapper-4.3
Processing ./virtualenvwrapper-4.3-py2-none-any.whl
Requirement already satisfied: virtualenv-clone in /nix/store/9bzknm7aykh5wdvjvwvs57w7qr763fik-python2.7-virtualenv-clone-0.2.5/lib/python2.7/site-packages (from virtualenvwrapper==4.3)
Requirement already satisfied: stevedore in /nix/store/p0i76rirnx51wr6anhkczgh0ab0ylkxj-python2.7-stevedore-1.7.0/lib/python2.7/site-packages (from virtualenvwrapper==4.3)
Requirement already satisfied: virtualenv in /nix/store/10xz1lzbjd1wpgixgb7vrsm93v6cypsq-python2.7-virtualenv-15.0.3/lib/python2.7/site-packages (from virtualenvwrapper==4.3)
Requirement already satisfied: argparse in /nix/store/kvzybcj6ggics24mrhvs6603zrmh096j-python2.7-argparse-1.4.0/lib/python2.7/site-packages (from stevedore->virtualenvwrapper==4.3)
Requirement already satisfied: pbr<2.0,>=1.3 in /nix/store/rlkdqlgmbv80q67jfv2h8ikhns5wh0yv-python2.7-pbr-1.8.1/lib/python2.7/site-packages (from stevedore->virtualenvwrapper==4.3)
Requirement already satisfied: six>=1.9.0 in /nix/store/w76fbr8bzyrjcjw5160zzdjj3d06p0y0-python2.7-six-1.10.0/lib/python2.7/site-packages (from stevedore->virtualenvwrapper==4.3)
Installing collected packages: virtualenvwrapper
Successfully installed virtualenvwrapper-4.3
~/virtualenvwrapper-4.3
/nix/store/cjdp052w7db6nvarg3yy13jjm7kprdsz-stdenv/setup: line 86: warning: here-document at line 78 delimited by end-of-file (wanted `EOF')
/nix/store/cjdp052w7db6nvarg3yy13jjm7kprdsz-stdenv/setup: eval: line 87: syntax error: unexpected end of file
builder for ‘/nix/store/3p1gvp6b2pf9nahps4xfg5iimcg3f7ld-python2.7-virtualenvwrapper-4.3.drv’ failed with exit code 2
error: build of ‘/nix/store/3p1gvp6b2pf9nahps4xfg5iimcg3f7ld-python2.7-virtualenvwrapper-4.3.drv’ failed
```
Channels:
```
$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-unstable
```
* System: NixOS: 17.03pre94694.fa4167c (Gorilla)
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: 17.03pre96925.1c50bdd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21168
