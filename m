From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chmod cannot operate on dangling symlink
Date: Fri, 11 Jan 2019 01:14:49 +0000
Message-ID: <51025.c453330031@nixpkgs.nixlore.dev>
In-Reply-To: <51025@nixpkgs.nixlore.dev>
References: <51025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51025#issuecomment-453330031
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been seeing this issue as well and bisected it down to changes in 5f894a67f565129ac683434c3040ba85c2df3750, and indeed reverting that commit fixes the issue for me. Here's a small example I used to bisect this:
```
with import ./. {};
let nixpkgs = lib.cleanSource (import <nixpkgs/nixos> {}).pkgs.path;
in runCommandNoCC "test"  {} ''
  readlink -e ${nixpkgs.outPath}
  echo > $out
''
```
which was invoked with:
```
$ nix-build run.nix -I nixpkgs=$PWD/nixpkgs-symlink
```
from within my local checkout, where `$PWD/nixpkgs-symlinks` is a symlink pointing to said checkout.

The example does work as expected if I change:
```
lib.cleanSource (import <nixpkgs/nixos> {}).pkgs.path
```
to
```
lib.cleanSource (import <nixpkgs> {}).pkgs.path
```
It also works fine when `<nixpkgs>` is pointed to a directory directly without any symlinks. Otherwise it seems just the symlink is available within the build environment and it can't be dereferenced at build time (assuming sandboxing is on..).

Unfortunately I don't quite understand what the commit in question is doing exactly, what might be causing this difference in behaviour and whether that's expected or not.

/cc @roberth who authored the changes
