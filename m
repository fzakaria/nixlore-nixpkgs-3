From: "eldargab" <eldargab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pybind11 fails to build on mac os
Date: Tue, 14 Jan 2020 06:30:28 +0000
Message-ID: <77660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77660
X-GitHub-Login: eldargab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Python package `pybind11` fails to build on mac os.

```
...
/tmp/nix-build-python3.7-pybind11-2.4.3.drv-0/source/include/pybind11/pybind11.h:1008:9: error: no matching function for call to 'operator delete'
...
error: build of '/nix/store/hb4rsprwcadi48rkjpvlxp2ahzf2j3p8-python3.7-pybind11-2.4.3.drv' failed
```

**To Reproduce**

```
nix-env -iA nixpkgs.python37Packages.pybind11
```

**Expected behavior**

Package successfully builds

**Metadata**

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.2.0, macOS 10.15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.2`
 - channels(eldar): `""`
 - channels(root): `"nixpkgs-20.03pre207249.7e8454fb856"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77660
