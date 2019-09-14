From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove Xfce 4.12
Date: Sat, 14 Sep 2019 02:46:10 +0000
Message-ID: <68737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68737
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
We have [Xfce 4.14](https://github.com/NixOS/nixpkgs/tree/master/pkgs/desktops/xfce4-14) in nixpkgs,  a [separate module]( https://github.com/NixOS/nixpkgs/blob/146532b27233e7ee895ab29c3b48fcb111082eeb/nixos/modules/services/x11/desktop-managers/xfce4-14.nix) just for this version and a [test](https://github.com/NixOS/nixpkgs/blob/20f8c3b984dbd5b12c17e3f97a9bab5340092102/nixos/tests/xfce4-14.nix).

All of these supersede what's used for Xfce 4.12 and we shouldn't have multiple versions of it in nixpkgs.

**Things to do**
Off the top of my head, these are the things that should be done to achieve this.
The `remove defunct xfce software` is going to need a keen eye.

- [x] move `pkgs/desktops/xfce4-14` -> `pkgs/desktops/xfce`
- [x] remove defunct xfce software (please use throw's)
- [x] alias `xfce4-14` to `xfce` (drop in 20.09)
- [x] move `nixos/tests/xfce4-14.nix` -> `nixos/tests/xfce.nix`
- [x] have xfce4-14 desktopManager support [`thunarPlugins`](https://github.com/NixOS/nixpkgs/blob/146532b27233e7ee895ab29c3b48fcb111082eeb/nixos/modules/services/x11/desktop-managers/xfce4-14.nix#L27) interface.
- [x] move/rename `services.xserver.desktopManager.xfce4-14` -> `services.xserver.desktopManager.xfce`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68737
