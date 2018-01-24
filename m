From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: matplotlib fails to install
Date: Wed, 24 Jan 2018 11:20:30 +0000
Message-ID: <34223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34223
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Starting a nix-shell with Python+matplotlib returns a collision error.
This happens for python35 as well as python36.

### Steps to reproduce

```
> nix-shell -p 'python35.withPackages(ps: with ps; [ matplotlib ])'
these derivations will be built:
[...]
  /nix/store/32mj6i0kvijapr2j0bxxbkhvl4dsw62v-python3-3.5.4-env.drv
[...]
building path(s) ‘/nix/store/lx79nrazwpsb5iarsrscsvsqwrgzdlg1-python3-3.5.4-env’
collision between `/nix/store/l9cnza6mi8z508d8z6xm59h1p57lghgw-python3.5-backports.ssl_match_hostname-3.5.0.1/lib/python3.5/site-packages/backports/__pycache__/__init__.cpython-35.pyc' and `/nix/store/bbylnxf405hm8k1f2p0v9b8frhs4kc7x-python3.5-backports.functools_lru_cache-1.4/lib/python3.5/site-packages/backports/__pycache__/__init__.cpython-35.pyc'
builder for ‘/nix/store/32mj6i0kvijapr2j0bxxbkhvl4dsw62v-python3-3.5.4-env.drv’ failed with exit code 25
error: build of ‘/nix/store/32mj6i0kvijapr2j0bxxbkhvl4dsw62v-python3-3.5.4-env.drv’ failed
/home/frijters/.nix-profile/bin/nix-shell: failed to build all dependencies
```

## Technical details

```
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-109-generic, Ubuntu, 16.04.3 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(frijters): `"nixpkgs-18.03pre125997.a8d0b805b19"`
 - nixpkgs: `/home/frijters/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34223
