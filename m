From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nix-build_fails_when_"src"_contains_Unicode_characters,_i.e?= =?utf-8?q?._"src_=3D_/tmp/cr=C3=A9at=C3=BAr"?=
Date: Sat, 23 Dec 2017 14:39:17 +0000
Message-ID: <8123.c353729379@nixpkgs.nixlore.dev>
In-Reply-To: <8123@nixpkgs.nixlore.dev>
References: <8123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8123#issuecomment-353729379
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce this with `src` anymore:
```
$ cat default.nix 
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

stdenv.mkDerivation {
  name = "creatur";
  src = "/tmp/créatúr";
}
$ nix-build
these derivations will be built:
  /nix/store/kaz4iwkk2ng7ml42b6qy1vb64b1irn3x-creatur.drv
building path(s) ‘/nix/store/jjcvrmjk7q47iyzkgzw21ncmk53zv7bk-creatur’
unpacking sources
unpacking source archive /tmp/créatúr
do not know how to unpack source archive /tmp/créatúr
builder for ‘/nix/store/kaz4iwkk2ng7ml42b6qy1vb64b1irn3x-creatur.drv’ failed with exit code 1
error: build of ‘/nix/store/kaz4iwkk2ng7ml42b6qy1vb64b1irn3x-creatur.drv’ failed
```
However, `name` should still be Nix store compatible, and that means no Unicode characters.
That's intended, see NixOS/nix#842:
```
$ cat default.nix 
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

stdenv.mkDerivation {
  name = "créatúr";
  src = "/tmp/créatúr";
}
$ nix-build
error: invalid character ‘�’ in name ‘créatúr’
```
