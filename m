From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs.runCommand: passAsFile (buildCommand can be very long)
Date: Sun, 29 May 2016 13:27:58 +0000
Message-ID: <15803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15803
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids the error:
```
$ nix-build test.nix 
these derivations will be built:
  /nix/store/4a0biq2941jb1bfk768siggssbpxj9p6-boo.drv
building path(s) ‘/nix/store/0dgrsami9039ia7vrai3v0mpbgmkkpq9-boo’
while setting up the build environment: executing ‘/nix/store/i7hx6w6zy3bv53f2xm1r23ya8qbzn4is-bash-4.3-p42/bin/bash’: Argument list too long
builder for ‘/nix/store/4a0biq2941jb1bfk768siggssbpxj9p6-boo.drv’ failed with exit code 1
error: build of ‘/nix/store/4a0biq2941jb1bfk768siggssbpxj9p6-boo.drv’ failed
```
Here is a http://sscce.org/:
```
with (import <nixpkgs> {});
with lib;

pkgs.runCommand "boo" {} ''
  ${concatMapStringsSep "\n" (i: "echo baaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa") (range 1 30000)}
''
```
Note: I wanted to make it optional based on`buildCommand` length,
but that seems pointless as I'm sure it's less performant.

This doesn't work yet, because stdenv has to be changed, but I'd like to know if in general it's something that can be generally used.

cc @edolstra if this is a bad idea (for performance reasons)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15803
base-commit: e645389834c01696748af90847f2e71be7b781b8
