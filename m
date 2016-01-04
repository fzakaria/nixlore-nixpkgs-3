From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Updates and fixes for Quake 3
Date: Mon, 04 Jan 2016 16:00:27 +0000
Message-ID: <12137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12137
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does several enhancements for our Quake packages:
1. Adds `ioquake3-git`, which doesn't suffer from compilation problems with new `gcc`, is ported to SDL2 and has other niceties.
2. Splits our data files into two parts -- Quake point release (common for all Quake games) and demo files.
3. Adds `quake3wrapper` for easy wrapping of Quake `pak`s.
4. Fixes it for the case of multiple `pak`s.

It also switches to the new mirrors for data files, adds `platforms` where applicable to build things on Hydra and has other minor enhancements.

I've also renamed `quake3game` to `ioquake3` for consistency (what if we add other engines in future?) and reworked directory structure.

This allows one to, for example, play full `Quake 3 Arena` with new `ioquake3-git` using:
```
{ nixpkgs ? import <nixpkgs> { } }:

let
  paks = nixpkgs.stdenv.mkDerivation {
    name = "quake3-arena";
    pak0 = ./baseq3/pak0.pk3;
    buildCommand = ''
      install -D -m644 $pak0 $out/baseq3/pak0.pk3
    '';
  };
in nixpkgs.quake3wrapper {
  game = nixpkgs.ioquake3-git;
  paks = [ paks nixpkgs.quake3pointrelease ];
}
```
cc @edolstra (maintainer of `ioquake`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12137
base-commit: 805d453bc227bd03afffa2feb8ac3accb46700e7
