From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tests: broken for docker-tools and kubernetes
Date: Sat, 24 Feb 2018 23:51:24 +0000
Message-ID: <35505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35505
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nixos/tests for docker-tools and kubernetes fail to build on current master b7a6c54851f09f24077c28713af94d4ba099ae38

It looks like this is caused by dockerTools.tarsum being broken under go 1.10.

### Steps to reproduce

On current master (with go 1.10):

``nix-build  '<nixpkgs/nixos/tests/docker-tools.nix>' ``

Fails with:
```
...
building path(s) ‘/nix/store/dfdf7vjqnxs1j39b5iddjypqvacm9dlz-docker-layer-bash’
Adding contents...
Adding /nix/store/9xg3d7r173zzybgh8v4lhf3zcf0wx51g-bash-4.4-p12
Packing layer...
Computing layer checksum...
builder for ‘/nix/store/5hm53q5azg46p06vg9jn8yyryqdf24jp-docker-layer-bash.drv’ failed with exit code 1
...
```
Similar error for kubernetes test:
``nix-build '<nixpkgs/nixos/tests/kubernetes/default.nix>' -A dns``

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.20, NixOS, 18.03pre129076.831ef4756e3 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre129076.831ef4756e3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35505
