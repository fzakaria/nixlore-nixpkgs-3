From: "caadar" <caadar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.xserver.extraLayouts option does not play well with startx command
Date: Wed, 08 Apr 2020 15:22:11 +0000
Message-ID: <84726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84726
X-GitHub-Login: caadar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [Nixos Manual](https://nixos.org/nixos/manual/#custom-xkb-layouts) (Version 20.03):
If you are manually starting the X server, you should set the argument `-xkbdir /etc/X11/xkb`, otherwise X won't find your layout files. For example with `xinit` run
```
$ xinit -- -xkbdir /etc/X11/xkb
```
It seems does not work: `setxkbmap some_custom_map` ends with `Error loading new keyboard description` output message.

Steps to reproduce the behavior:

Prepare any `some_custom_map`, that appeares in the `/etc/X11/xkb`
directory after switch, but
```
$ startx -- -xkbdir /etc/X11/xkb
```
that produce in my case
```
xinit /home/user/.xinitrc -- /nix/store/wdvb4nslzcaqihj3ga29ria8n27yxds1-xorg-server-1.20.7/bin/X :0 -xkbdir /etc/X11/xkb -auth /home/user/.serverauth.19449
```
has no effect: X started, but `setxkbmap some_custom_map` ends with `Error loading new keyboard description` output. Expected behavior: `setxkbmap some_custom_map` activates `some_custom_map`.

All works fine with
```
$ startx -- /run/current-system/sw/bin/X vt1
```
So, `-xkbdir /etc/X11/xkb` commandline option does not work with `xorg-server` derivation, that was not includes `some_custom_map`, and this seems useless if `xorg-server` derivation actually contains `some_custom_map`.

May be `nixpkgs.xorg.xinit` should be overriden in the `extra-layouts.nix` by default along with `nixpkgs.xorg.setxkbmap`, `nixpkgs.xorg.xkbcomp` etc?

**Metadata**
`nix-shell -p nix-info --run "nix-info -m"` output:
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.4.30, NixOS, 20.03.git.0bb35152be8 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(user): `""`
 - channels(root): `""`
 - nixpkgs: `/home/src/nixos/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: services.xserver.extraLayouts
# a list of nixos modules affected by the problem
module: extra-layouts.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84726
