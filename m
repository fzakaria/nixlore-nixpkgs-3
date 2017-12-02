From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tex from tetex segfaults
Date: Sat, 02 Dec 2017 20:47:12 +0000
Message-ID: <32264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32264
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `tex` program from the `tetex` package segfaults.

### Steps to reproduce

Run:

``` shell
$ nix-shell --pure -p tetex --run tex
```

type anything, then return:

```
This is TeX, Version 3.141592 (Web2C 7.5.4)                                                                                                                                                
**something                                                                                                                                                                          
/run/user/1000/nix-shell.s4CXAR/rc: line 1: 15467 Segmentation fault      tex   
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.63, NixOS, 17.09.2138.48bf1f43cd (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(thblt): `""`
 - channels(root): `"nixos-17.09.2138.48bf1f43cd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32264
