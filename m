From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix search nodejs` VS `nox nodejs`
Date: Sun, 27 Oct 2019 17:06:50 +0000
Message-ID: <72112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72112
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
i would like to use Node 12

`nix search nodejs` doesn't find `nodejs-12_x` whereas `nox nodejs` find it

**To Reproduce**
i'm using `nixos-19-09`'s channel

```
nix-channel --list
home-manager https://github.com/rycee/home-manager/archive/release-19.03.tar.gz
nixos https://nixos.org/channels/nixos-19.09
nixos-unstable https://nixos.org/channels/nixos-unstable
```

i have updated the cache

```
nix-channel --update
unpacking channels...
```

`nox` find `node-12_x`

```
nox nodejs
1 hxnodejs-4.0.9 (nixos-unstable.haxePackages.hxnodejs_4)
    Extern definitions for node.js 4.x
2 hxnodejs-6.9.0 (nixos-unstable.haxePackages.hxnodejs_6)
    Extern definitions for node.js 6.9
3 nodejs-10.16.3 (nixos-unstable.nodejs)
    Event-driven I/O framework for the V8 JavaScript engine
4 nodejs-10.16.3 (nixos-unstable.nodejs-10_x)
    Event-driven I/O framework for the V8 JavaScript engine
5 nodejs-12.13.0 (nixos-unstable.nodejs-12_x)
    Event-driven I/O framework for the V8 JavaScript engine
6 nodejs-slim-10.16.3 (nixos-unstable.nodejs-slim)
    Event-driven I/O framework for the V8 JavaScript engine
7 nodejs-slim-12.13.0 (nixos-unstable.nodejs-slim-12_x)
    Event-driven I/O framework for the V8 JavaScript engine
8 hxnodejs-4.0.9 (nixos.haxePackages.hxnodejs_4)
    Extern definitions for node.js 4.x
9 hxnodejs-6.9.0 (nixos.haxePackages.hxnodejs_6)
    Extern definitions for node.js 6.9
10 nodejs-10.16.0 (nixos.nodejs)
    Event-driven I/O framework for the V8 JavaScript engine
11 nodejs-10.16.0 (nixos.nodejs-10_x)
    Event-driven I/O framework for the V8 JavaScript engine
12 nodejs-12.5.0 (nixos.nodejs-12_x)
    Event-driven I/O framework for the V8 JavaScript engine
13 nodejs-slim-10.16.0 (nixos.nodejs-slim)
    Event-driven I/O framework for the V8 JavaScript engine
14 nodejs-slim-12.5.0 (nixos.nodejs-slim-12_x)
    Event-driven I/O framework for the V8 JavaScript engine
Packages to install: ^C^CAborted!
```

But `nix search` don't find it

```
nix search --update-cache nodejs
* nixpkgs.haxePackages.hxnodejs_4 (hxnodejs)
  Extern definitions for node.js 4.x

* nixpkgs.haxePackages.hxnodejs_6 (hxnodejs)
  Extern definitions for node.js 6.9

* nixpkgs.nodejs (nodejs)
  Event-driven I/O framework for the V8 JavaScript engine

* nixpkgs.nodejs-10_x (nodejs)
  Event-driven I/O framework for the V8 JavaScript engine

* nixpkgs.nodejs-11_x (nodejs)
  Event-driven I/O framework for the V8 JavaScript engine

* nixpkgs.nodejs-8_x (nodejs)
  Event-driven I/O framework for the V8 JavaScript engine

* nixpkgs.nodejs-slim (nodejs-slim)
  Event-driven I/O framework for the V8 JavaScript engine

* nixpkgs.nodejs-slim-10_x (nodejs-slim)
  Event-driven I/O framework for the V8 JavaScript engine

* nixpkgs.nodejs-slim-11_x (nodejs-slim)
  Event-driven I/O framework for the V8 JavaScript engine

* nixpkgs.nodejs-slim-8_x (nodejs-slim)
  Event-driven I/O framework for the V8 JavaScript engine
```

**Expected behavior**
i would like to be able to use NodeJS 12

i would like to have the same results with `nix search` and `nox`

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.03.173619.d15a31f88a2 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(pinage404): `"home-manager-19.03, nixos-19.09.941.27a5ddcf747, nixos-unstable-20.03pre198214.4cd2cb43fb3"`
 - channels(root): `"nixos-19.03.173619.d15a31f88a2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
# a list of nixos modules affected by the problem
module:
```

i don't know how to fill this fields, maybe that :

https://github.com/NixOS/nixpkgs/blob/27a5ddcf747fb2bb81ea9c63f63f2eb3eec7a2ec/pkgs/development/web/nodejs/nodejs.nix#L126

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72112
