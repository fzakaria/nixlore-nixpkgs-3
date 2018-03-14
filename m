From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installed nodePackage has a dependency issue
Date: Wed, 14 Mar 2018 12:17:29 +0000
Message-ID: <36981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36981
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I install the [dat](https://www.npmjs.com/package/dat) package using Nix, the `append-tree` dependency loads a `process-nextick-args` package whose version is out of the desired range.

`append-tree` [wants `process-nextick-args` version 1.x](https://github.com/mafintosh/append-tree/blob/69c89bc4ffd78d09b3bfdb95f14da54ac27f11d3/package.json#L12), but it gets version 2.x somehow, which has breaking changes that cause the `dat` package to become unusable.

### Steps to reproduce

(I'm using unstable channel)

```console
$ nix-shell --pure -p 'nodePackages.dat'
$ dat -v
13.10.0
$ dat init
Welcome to dat program!

[...omitted...]

Title:  Test
Description:  Testing dat module

/nix/store/nzpc1pymvd3f1hcm8mcdcgpiipgyw6mm-node-dat-13.10.0/lib/node_modules/dat/node_modules/append-tree/index.js
  if (cached) return nextTick(cb, null, cached, seq)
                     ^

TypeError: nextTick is not a function
[...omitted...]
```

The TypeError on the last line now reoccurs with every other dat command issued.

The TypeError does not occur when installing `dat` through npm, and dat will work as advertised:

```console
$ npm i dat
$ ./node_modules/.bin/dat -v
13.10.0
$ ./node_modules/.bin/dat init
```

## Technical details

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.24, NixOS, 18.03pre130932.cc4677c36ee (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03pre130932.cc4677c36ee"`
 - channels(avaq): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36981
