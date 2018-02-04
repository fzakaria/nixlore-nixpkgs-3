From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: racket broken since 6.10 introduced back in August
Date: Sun, 04 Feb 2018 00:49:09 +0000
Message-ID: <34576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34576
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

racket does not build on MacOS. I git-bisected, and the commit that introduced the issue is:

`8dc06a23856292fc148d430b1cc88c723aa8b639`
`Sat Aug 26 18:35:40 2017 +0200`
`racket: 6.9 -> 6.10`

The error looks different now from how it looked back then. Back then it passed `configure` and later got a link error. Now it fails already in `configure`.

### Steps to reproduce
```
$ nix-build -A racket '<nixpkgs>'
[ . . . ]
checking for gcc... gcc
checking whether the C compiler works... no
configure: error: in `/private/tmp/nix-build-racket-6.11.drv-1/racket-6.11/src/build':
configure: error: C compiler cannot create executables
See `config.log' for more details
builder for ‘/nix/store/sasd6rvr4zx22xg0zd5wfpydymcxf2l4-racket-6.11.drv’ failed with exit code 77
error: build of ‘/nix/store/sasd6rvr4zx22xg0zd5wfpydymcxf2l4-racket-6.11.drv’ failed```
```

config.log:

```
[ . . . ]
configure:3680: checking whether the C compiler works
configure:3702: gcc    conftest.c  >&5
/nix/store/pk7pbzir6kxwzqb4n5wasqjs9fvl1nx9-gcc-wrapper-7.2.0/bin/as: assembler (clang) not installed
configure:3706: $? = 1
configure:3744: result: no
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME ""
| #define PACKAGE_TARNAME ""
| #define PACKAGE_VERSION ""
| #define PACKAGE_STRING ""
| #define PACKAGE_BUGREPORT ""
| #define PACKAGE_URL ""
| #define USE_SINGLE_FLOATS 1
| /* end confdefs.h.  */
|
| int
| main ()
| {
|
|   ;
|   return 0;
| }
[ . . . ]
```

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(clacke): `"nixpkgs-18.03pre126020.931a0b8be80"`
 - nixpkgs: `/Users/clacke/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34576
