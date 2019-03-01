From: "lrworth" <lrworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DYLD_LIBRARY_PATH removed when set in the shell.nix
Date: Fri, 01 Mar 2019 21:57:27 +0000
Message-ID: <11171.c468826033@nixpkgs.nixlore.dev>
In-Reply-To: <11171@nixpkgs.nixlore.dev>
References: <11171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11171#issuecomment-468826033
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still happens for me, and I've narrowed it down further. Given this nix file:
```
{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
  DYLD = "hello";
  DYLD_ = "hello";
}
```
inside nix-shell we see `$DYLD` but not `$DYLD_` (and in general no variables beginning with `DYLD_`).
