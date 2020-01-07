From: "butterthebuddha" <butterthebuddha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install python3-3.9.0a2 on macOS
Date: Tue, 07 Jan 2020 05:32:28 +0000
Message-ID: <77178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77178
X-GitHub-Login: butterthebuddha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Attempting to run `nix-env -i python3-3.9.0a2` results in the following error:
```
~ λ nix-env -i python3-3.9.0a2
replacing old 'python3-3.8.1'
installing 'python3-3.9.0a2'
these derivations will be built:
  /nix/store/3h78x3d1c74ia5bn5654kng4sdr3lybv-python3-3.9.0a2.drv
building '/nix/store/3h78x3d1c74ia5bn5654kng4sdr3lybv-python3-3.9.0a2.drv'...
unpacking sources
unpacking source archive /nix/store/5asbwgxy77dvww0zjg2hrj7z99xi08dm-Python-3.9.0a2.tar.xz
source root is Python-3.9.0a2
setting SOURCE_DATE_EPOCH to timestamp 1576705419 of file Python-3.9.0a2/Misc/NEWS
patching sources
applying patch /nix/store/gd8ycd6j3qhcq1qccaqz68zdq5l4c2wf-no-ldconfig.patch
patching file Lib/ctypes/util.py
applying patch /nix/store/9kwzs3pplms8sijf55sdryypzvic4x1s-python-3.x-distutils-C++.patch
patching file Lib/_osx_support.py
patching file Lib/distutils/cygwinccompiler.py
patching file Lib/distutils/sysconfig.py
Hunk #1 FAILED at 170.
Hunk #2 FAILED at 187.
Hunk #3 succeeded at 225 (offset 17 lines).
2 out of 3 hunks FAILED -- saving rejects to file Lib/distutils/sysconfig.py.rej
patching file Lib/distutils/unixccompiler.py
Hunk #3 FAILED at 183.
1 out of 3 hunks FAILED -- saving rejects to file Lib/distutils/unixccompiler.py.rej
patching file Makefile.pre.in
Hunk #1 succeeded at 603 (offset 19 lines).
builder for '/nix/store/3h78x3d1c74ia5bn5654kng4sdr3lybv-python3-3.9.0a2.drv' failed with exit code 1
error: build of '/nix/store/3h78x3d1c74ia5bn5654kng4sdr3lybv-python3-3.9.0a2.drv' failed
```
This also breaks `nix-env -u`.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -i python3-3.9.0a2`

**Expected behavior**
Expected `python3-3.9.0a2` to install without errors.

**Metadata**
```
~ λ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/alffiy5zms65pl35zkgzyw26kz6bmyjv-DarwinTools-1
  /nix/store/v8m58j7l2sz816gyg06h449cbc5yzpi6-nix-info
copying path '/nix/store/alffiy5zms65pl35zkgzyw26kz6bmyjv-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/v8m58j7l2sz816gyg06h449cbc5yzpi6-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.2.0, macOS 10.15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.2`
 - channels(anrddh): `""`
 - channels(root): `"nixpkgs-20.03pre207249.7e8454fb856"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3-3.9.0a2
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77178
