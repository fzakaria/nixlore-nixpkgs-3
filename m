From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gtk2 themes don't work in KDE unless gtk2 package is installed explicitly
Date: Thu, 26 Sep 2019 05:39:11 +0000
Message-ID: <69455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69455
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After update to nixos-unstable Gtk2 themes that use pixbuf engine (breeze-gtk, adwaiita) don't work in KDE unless gtk2 package is installed explicitly.

**To Reproduce**
Steps to reproduce the behavior:
1. Install gtk2 theme that uses pixbuf engine. I tried both breeze-gtk and adwaitta
2. Select installed theme as gtk2 theme. I tried both KDE's GTK application style module and lxappearance
3. Selected theme is not working. Instead default motif-like theme  is used.
4. When running lxappearance from console we can see warnings like
```
(lxappearance:17802): Gtk-WARNING **: 08:18:34.629: Unable to locate theme engine in module_path: "pixmap",
```

**Expected behavior**
Gtk2 themes should work correctly.

**Screenshots**
![Screenshot_20190926_082529](https://user-images.githubusercontent.com/321946/65660513-9a6a6d80-e037-11e9-9abf-0848fbba9a7c.png)

![Screenshot_20190926_082629](https://user-images.githubusercontent.com/321946/65660535-a8b88980-e037-11e9-98ae-734dca12a3a0.png)

**Additional context**
Explicit installation of `gtk2` package solves this issue. 
Issue was not present in nixos-19.03pre version until recent update to nixos-unstable.

**Metadata**
- system: `"x86_64-linux"`
 - host os: `Linux 5.3.0, NixOS, 20.03pre193829.f0fec244ca3 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-20.03pre193829.f0fec244ca3"`
 - channels(alapshin): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - gtk2
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69455
