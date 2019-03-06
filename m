From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: udocker is failing on master
Date: Wed, 06 Mar 2019 18:11:37 +0000
Message-ID: <56972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56972
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I stumbled upon this package broken while working on #56927, filing an issue to track it. Tested on commit 51fdca9cad1e627d127dd1274798d2b4a2ad8326.

### Steps to reproduce

```
 λ nix-shell -p nur.repos.kalbasit.nix-verify --run 'nix-verify -I nixpkgs=`pwd` -A udocker'
$ exec env -i NIXPKGS_ALLOW_UNFREE=1 nix-build -I nixpkgs=/yl/code/opensource/base/src/github.com/NixOS/nixpkgs -A udocker
these derivations will be built:
  /nix/store/cv7rm44h8ac2riyj4s8pw0fr92klm0a2-udocker-1.1.1.drv
these paths will be fetched (2.10 MiB download, 9.17 MiB unpacked):
  /nix/store/bclyfyvlk2wk61zhssar9ivlfl9aw34r-runc-1.0.0-rc6
  /nix/store/gl511zshm42p1h0rw0f5f2mjh41dv3w0-runc-1.0.0-rc6-bin
copying path '/nix/store/gl511zshm42p1h0rw0f5f2mjh41dv3w0-runc-1.0.0-rc6-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/bclyfyvlk2wk61zhssar9ivlfl9aw34r-runc-1.0.0-rc6' from 'https://cache.nixos.org'...
building '/nix/store/cv7rm44h8ac2riyj4s8pw0fr92klm0a2-udocker-1.1.1.drv' on 'ssh://builder@zeus.home.nasreddine.com'...
copying path '/nix/store/gl511zshm42p1h0rw0f5f2mjh41dv3w0-runc-1.0.0-rc6-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/bclyfyvlk2wk61zhssar9ivlfl9aw34r-runc-1.0.0-rc6' from 'https://cache.nixos.org'...
unpacking sources
unpacking source archive /nix/store/1i0dbkb2jrzxw41j6ir7qdnmv79nxz1b-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/utils/proot_temp.patch
patching sources
configuring
building
running bdist_wheel
running build
running build_scripts
creating build
creating build/scripts-2.7
copying and adjusting udocker -> build/scripts-2.7
changing mode of build/scripts-2.7/udocker from 644 to 755
installing to build/bdist.linux-x86_64/wheel
running install
running install_egg_info
running egg_info
creating udocker.egg-info
writing udocker.egg-info/PKG-INFO
writing top-level names to udocker.egg-info/top_level.txt
writing dependency_links to udocker.egg-info/dependency_links.txt
writing manifest file 'udocker.egg-info/SOURCES.txt'
reading manifest file 'udocker.egg-info/SOURCES.txt'
writing manifest file 'udocker.egg-info/SOURCES.txt'
Copying udocker.egg-info to build/bdist.linux-x86_64/wheel/udocker-1.1.1-py2.7.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/udocker-1.1.1.data
creating build/bdist.linux-x86_64/wheel/udocker-1.1.1.data/scripts
copying build/scripts-2.7/udocker -> build/bdist.linux-x86_64/wheel/udocker-1.1.1.data/scripts
changing mode of build/bdist.linux-x86_64/wheel/udocker-1.1.1.data/scripts/udocker to 755
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/udocker-1.1.1.dist-info/WHEEL
creating 'dist/udocker-1.1.1-py2-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'udocker-1.1.1.data/scripts/udocker'
adding 'udocker-1.1.1.dist-info/LICENSE'
adding 'udocker-1.1.1.dist-info/METADATA'
adding 'udocker-1.1.1.dist-info/WHEEL'
adding 'udocker-1.1.1.dist-info/top_level.txt'
adding 'udocker-1.1.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
installing
/build/source/dist /build/source
DEPRECATION: Python 2.7 will reach the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 won't be maintained after that date. A future version of pip will drop support for Python 2.7.
Processing ./udocker-1.1.1-py2-none-any.whl
Installing collected packages: udocker
Successfully installed udocker-1.1.1
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fxq6akanz8abg406m9rda5dgd0zl9jdr-udocker-1.1.1
strip is /nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fxq6akanz8abg406m9rda5dgd0zl9jdr-udocker-1.1.1/lib  /nix/store/fxq6akanz8abg406m9rda5dgd0zl9jdr-udocker-1.1.1/bin
patching script interpreter paths in /nix/store/fxq6akanz8abg406m9rda5dgd0zl9jdr-udocker-1.1.1
checking for references to /build/ in /nix/store/fxq6akanz8abg406m9rda5dgd0zl9jdr-udocker-1.1.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/fxq6akanz8abg406m9rda5dgd0zl9jdr-udocker-1.1.1
Rewriting #!/nix/store/ih03q5vi6kj278l4jk4kh41lqyagzzdi-python-2.7.15/bin/python2.7 to #!/nix/store/ih03q5vi6kj278l4jk4kh41lqyagzzdi-python-2.7.15
wrapping `/nix/store/fxq6akanz8abg406m9rda5dgd0zl9jdr-udocker-1.1.1/bin/udocker'...
running install tests
/nix/store/63karsgdg7fm3q0if4zfd7apbd8ac1ci-stdenv-linux/setup: line 1311: nosetests: command not found
builder for '/nix/store/cv7rm44h8ac2riyj4s8pw0fr92klm0a2-udocker-1.1.1.drv' failed with exit code 127
error: build of '/nix/store/cv7rm44h8ac2riyj4s8pw0fr92klm0a2-udocker-1.1.1.drv' on 'ssh://builder@zeus.home.nasreddine.com' failed: builder for '/nix/store/cv7rm44h8ac2riyj4s8pw0fr92klm0a2-udocker-1.1.1.drv' failed with exit code 127
builder for '/nix/store/cv7rm44h8ac2riyj4s8pw0fr92klm0a2-udocker-1.1.1.drv' failed with exit code 1
error: build of '/nix/store/cv7rm44h8ac2riyj4s8pw0fr92klm0a2-udocker-1.1.1.drv' failed
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.23, NixOS, 18.09pre-git (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `""`
 - channels(kalbasit): `"home-manager-18.09, nixpkgs-18.09.932.09195057114"`
 - channels(yl): `""`
 - nixpkgs: `/run/current-system/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56972
