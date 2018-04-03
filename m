From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-shell-extensions-3.28 are broken on unstable
Date: Tue, 03 Apr 2018 10:43:16 +0000
Message-ID: <38377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38377
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The meson build doesn't compile the schemas, opting to do it instead in a package shell script. Unfortunately it seems that compiling the schemas aren't enough to make all the extensions work. In particular at least `user-theme` and `apps-menu` still won't work (seems to fix `window-list` though).

With the schemas installed Tweaks simply complains that the `user-theme` extension is incorrectly installed.

`apps-menu` complains about lacking any typelib file for `GMenu`.

I'm not sure how well these extensions worked before 3.28, but a report on irc indicated that `user-theme` at least worked before.

cc @jtojnar 

### Steps to reproduce

Run Tweaks on nixos-unstable, try to enable eg. the `User Themes` extension under `Extensions` or `Applications Menu`. 

## Technical details

Running a schema fix on top of 80e730c9a41ee327308144ffcde47f03a148e7c2

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.14, NixOS, 18.09.git.e1635e06580 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(hed): `"unstable-18.03pre126246.a4f433c03cc"`
 - channels(root): `"nixos-17.09.2498.a9ffb7b0b5a"`
 - nixpkgs: `/home/hed/nixpkgs/channel`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38377
