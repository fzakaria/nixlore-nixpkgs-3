From: "abbec" <abbec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elm package is broken
Date: Thu, 19 Dec 2019 12:57:39 +0000
Message-ID: <75941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75941
X-GitHub-Login: abbec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The elm package fails to build because of `snap-server` failing to build

**To Reproduce**
```
nix-env -iA nixpkgs.elmPackages.elm

src/Snap/Internal/Http/Server/TLS.hs:108:14: error:
    Not in scope: ‘Socket.bindSocket’
    Perhaps you meant one of these:
      ‘Socket.fdSocket’ (imported from Network.Socket),
      ‘Socket.mkSocket’ (imported from Network.Socket),
      ‘Socket.withFdSocket’ (imported from Network.Socket)
    Module ‘Network.Socket’ does not export ‘bindSocket’.
    |
108 |              Socket.bindSocket sock addr
    |              ^^^^^^^^^^^^^^^^^

builder for '/nix/store/71cdi2kbihkqd4f3p4n2kmz31i3wk2za-snap-server-1.1.1.1.drv' failed with exit code 1
```


**Expected behavior**
Elm is installed.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
https://hydra.nixos.org/build/108513559 shows that it has been failing since 2019-12-05 11:05:31.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-1062.9.1.el7.x86_64, CentOS Linux, 7 (Core)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(albert.cervin): `"nixpkgs-20.03pre205792.fb1bc1b891f"`
 - nixpkgs: `/mnt/home/albert.cervin/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75941
