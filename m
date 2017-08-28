From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-shell doesn't build because of gjs-internals dependency
Date: Mon, 28 Aug 2017 21:44:02 +0000
Message-ID: <28658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28658
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://github.com/NixOS/nixpkgs/commit/6ce688c3d826aafb17f1e410c0e7ccb057c65187 upgrades `gnome-shell` to `spidermonkey_31` and https://github.com/NixOS/nixpkgs/commit/5dacc53af3f4537fab693952b5f13b6cafcde6d4 removes `spidermonkey_24`.

However, as of `v3.22`, `gnome-shell` still depends on `gjs-internals.pc` which is only part of `spidermonkey_24`. The commit to remove use of `gjs-internals`, is only in `3.23`: https://github.com/GNOME/gnome-shell/commit/7a29cc47d4429b0452db9b7cad1f4614935e092b

So, the really weird thing is, via github search, I found a commit to fix this https://github.com/NixOS/nixpkgs/commit/a558519a55065bc48bbe535d3d0fbc08c183e910 and github shows that it's in the `master` branch, but somehow the commit seems to be missing from https://github.com/NixOS/nixpkgs/commits/master/pkgs/desktops/gnome-3/3.22/core/gjs. My local `git log` is consistent with it not being there.

@globin @vcunat, did that not make it into master? Why would github think that it did?

Should we upgrade to `gnome-24` instead of using that fix? Upgrade only `gnome-shell` to `24`? @lethalman 

### Steps to reproduce

https://gist.github.com/bendlas/b3ab0d2850916b850545cf9e92492f23
https://hydra.nixos.org/build/59244165/nixlog/1
https://github.com/NixOS/nixpkgs/issues/28643

## Technical details

* System: 17.09-pre-e9b99ee1aca05aff (Hummingbird) https://github.com/bendlas/nixpkgs/commit/7767c5ae852c1098fa0dae975bcb668c06e5078d
* Nix version: nix-env (Nix) 1.11.13
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28658
