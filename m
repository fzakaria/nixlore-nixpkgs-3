From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudatoolkit not able to build on recent versions of release-19.03 and master
Date: Wed, 20 Mar 2019 03:20:17 +0000
Message-ID: <57939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57939
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It appears that `cudatoolkit` is no longer able to build on recent versions of the `master` and `release-19.03` branches.

### Steps to reproduce

Here's what happens when I try to build `cudatoolkit` on recent versions of `master` or `release-19.03`:
```console
$ cd /some/path/to/my/nixpkgs
$ git checkout 419fbda8d9c4b0b # a recent version of `master` that doesn't work
$ nix-build -A cudatoolkit
these derivations will be built:
  /nix/store/77cg7gs2dqwikw2pqgh56sa3nqjrma57-cudatoolkit-9.2.148.1.drv
building '/nix/store/77cg7gs2dqwikw2pqgh56sa3nqjrma57-cudatoolkit-9.2.148.1.drv'...
unpacking sources
Creating directory pkg
Creating directory pkg
Verifying archive integrity... All good.
...
nix/store/czhzlj0iikfawrsaklhs1llp6132d2sb-cudatoolkit-9.2.148.1/bin/.nsight-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/sh"
/nix/store/czhzlj0iikfawrsaklhs1llp6132d2sb-cudatoolkit-9.2.148.1/jre/bin/jcontrol: interpreter directive changed from "/bin/bash" to "/nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/bash"
checking for references to /tmp/nix-build-cudatoolkit-9.2.148.1.drv-0/ in /nix/store/czhzlj0iikfawrsaklhs1llp6132d2sb-cudatoolkit-9.2.148.1...
moving /nix/store/czhzlj0iikfawrsaklhs1llp6132d2sb-cudatoolkit-9.2.148.1/lib64/* to /nix/store/czhzlj0iikfawrsaklhs1llp6132d2sb-cudatoolkit-9.2.148.1/lib
patching script interpreter paths in /nix/store/jlirfq1zgl99r3dj7ji5lclwvgq83jam-cudatoolkit-9.2.148.1-lib
checking for references to /tmp/nix-build-cudatoolkit-9.2.148.1.drv-0/ in /nix/store/jlirfq1zgl99r3dj7ji5lclwvgq83jam-cudatoolkit-9.2.148.1-lib...
patching script interpreter paths in /nix/store/kchksl6nsmrpfj2xwznn0jf8d552b03a-cudatoolkit-9.2.148.1-doc
checking for references to /tmp/nix-build-cudatoolkit-9.2.148.1.drv-0/ in /nix/store/kchksl6nsmrpfj2xwznn0jf8d552b03a-cudatoolkit-9.2.148.1-doc...
running install tests
no Makefile or custom buildPhase, doing nothing
/nix/store/czhzlj0iikfawrsaklhs1llp6132d2sb-cudatoolkit-9.2.148.1/bin /tmp/nix-build-cudatoolkit-9.2.148.1.drv-0
Executing 'bin2c --version':
bin2c: NVIDIA (R) File to C data converter
Copyright (c) 2005-2018 NVIDIA Corporation
Built on Tue_Jun_12_23:06:08_CDT_2018
Cuda compilation tools, release 9.2, V9.2.148
Executing 'cuda-gdb --version':
Traceback (most recent call last):
  File "/usr/lib/python2.7/site.py", line 554, in <module>
    main()
  File "/usr/lib/python2.7/site.py", line 536, in main
    known_paths = addusersitepackages(known_paths)
  File "/usr/lib/python2.7/site.py", line 272, in addusersitepackages
    user_site = getusersitepackages()
  File "/usr/lib/python2.7/site.py", line 247, in getusersitepackages
    user_base = getuserbase() # this will also set USER_BASE
  File "/usr/lib/python2.7/site.py", line 237, in getuserbase
    USER_BASE = get_config_var('userbase')
  File "/usr/lib/python2.7/sysconfig.py", line 587, in get_config_var
    return get_config_vars().get(name)
  File "/usr/lib/python2.7/sysconfig.py", line 533, in get_config_vars
    _init_posix(_CONFIG_VARS)
  File "/usr/lib/python2.7/sysconfig.py", line 417, in _init_posix
    from _sysconfigdata import build_time_vars
  File "/usr/lib/python2.7/_sysconfigdata.py", line 6, in <module>
    from _sysconfigdata_nd import *
ImportError: No module named _sysconfigdata_nd
builder for '/nix/store/77cg7gs2dqwikw2pqgh56sa3nqjrma57-cudatoolkit-9.2.148.1.drv' failed with exit code 1
error: build of '/nix/store/77cg7gs2dqwikw2pqgh56sa3nqjrma57-cudatoolkit-9.2.148.1.drv' failed
```
I've also tried `cudatoolkit_10_0` and I get the same error.

Note that cudatoolkit **does** build correctly on the latest version of the `release-18.09` branch.

Here's a `git diff` between the cudatoolkit derivation between release-18.09 and release-19.03.  It looks like a post-install check was added that may be failing?

https://gist.github.com/cdepillabout/fa33772cf01f4ded507f09b1e4f52420

It doesn't look like there is a maintainer for `cudatoolkit`, so I'm not sure who to ping, but it looks like @knedlsepp recent made a few changes to the derivation.  Also pinging @FRidh since it looks like he is in charge of the Python stuff, and the above error appears to be python-related.  Maybe there has been some related change in Python stuff between 18.09 and 19.03.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-45-generic, Ubuntu, 18.04.2 LTS (Bionic Beaver)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.1`
 - channels(root): `"nixpkgs-19.03pre167257.c2b8270fb87"`
 - channels(dennis): `"nixpkgs-19.09pre171945.b36dc66bfea"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57939
