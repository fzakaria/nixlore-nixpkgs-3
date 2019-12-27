From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.xserver.extraLayouts aren't honored by GNOME 3
Date: Fri, 27 Dec 2019 22:08:54 +0000
Message-ID: <76590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76590
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Keyboard layouts added using `services.xserver.extraLayouts` do not show up in the GNOME 3 control center. Under Xorg they can still be activated with `setxkbmap`, but not under Wayland.

**To Reproduce**
Steps to reproduce the behavior:
1. add a custom layout in `<nixos-config>`
2. rebuild nixos and switch to the new configuration (and relog)
3. Go to the GNOME settings under country & language, click the plus and look for the new layout.

**Expected behavior**
The custom layout should be available and usable.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
The switch to Wayland is probably why GNOME is overriding the X11 defaults. The solution is to make `gsd-daemon` work for us rather than fight against it.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.91, NixOS, 19.09.1686.69ed29f5f41 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1686.69ed29f5f41"`
 - channels(louis): `"nixos-unstable-20.03pre206438.a06925d8c60"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76590
