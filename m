From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: pip collision
Date: Fri, 07 Oct 2016 12:46:21 +0000
Message-ID: <19327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19327
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ nix-shell -E "with import <nixpkgs> {}; (pkgs.python35.withPackages(ps: with ps; [pip ])).env" --pure
these derivations will be built:
  /nix/store/dxp8rf68zs38vz0glh64afcy3w327n3w-python3-3.5.2-env.drv
building path(s) ‘/nix/store/k8vsn2jhb0nf2h6rjkc65r4rgkr82008-python3-3.5.2-env’
collision between `/nix/store/wwcmrvwwqv9gxx40xwhbprhmkvzcdddw-python3.5-pip-8.1.2/bin/pip3' and `/nix/store/8wshs9znf0kkwbyj4fvdy69ssadm3vmq-python3-3.5.2/bin/pip3'
builder for ‘/nix/store/dxp8rf68zs38vz0glh64afcy3w327n3w-python3-3.5.2-env.drv’ failed with exit code 25
error: build of ‘/nix/store/dxp8rf68zs38vz0glh64afcy3w327n3w-python3-3.5.2-env.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
## Technical details
- master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19327
