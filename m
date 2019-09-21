From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce4-14 cannot be enabled alongside some other desktop environemnts
Date: Sat, 21 Sep 2019 12:36:50 +0000
Message-ID: <69208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69208
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I use to enable more than one window manager and/or desktop environment on my NixOS system, and the user is free to choose which one he desires at login time. One of those is xfce.

When xfce4-14 and gnome3 are both enabled, the following error is reported:
```
error: The unique option `networking.networkmanager.basePackages.crda' is defined multiple times, in:
 - /alt/nixpkgs-channels/nixos/modules/services/x11/desktop-managers/gnome3.nix
 - /alt/nixpkgs-channels/nixos/modules/services/x11/desktop-managers/xfce4-14.nix.
```

When xfce4-14 and lxqt are both enabled, the following error is reported:
```
error: The unique option `services.gvfs.package' is defined multiple times, in:
 - /alt/nixpkgs-channels/nixos/modules/services/x11/desktop-managers/lxqt.nix
 - /alt/nixpkgs-channels/nixos/modules/services/x11/desktop-managers/xfce4-14.nix.
```

When xfce4-14 and pantheon are both enabled, the following error is reported:
```
error: The unique option `networking.networkmanager.basePackages.crda' is defined multiple times, in:
 - /alt/nixpkgs-channels/nixos/modules/services/x11/desktop-managers/pantheon.nix
 - /alt/nixpkgs-channels/nixos/modules/services/x11/desktop-managers/xfce4-14.nix.
```

Can something be done to avoid fix this?


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0, NixOS, 20.03pre193722.a7f002ac41d (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-20.03pre193781.d484f2b7fc0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services.xserver.desktopManager.xfce4-14
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69208
