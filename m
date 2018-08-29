From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-vm-tools doesn't enable display autoscaling on Wayland
Date: Wed, 29 Aug 2018 14:22:09 +0000
Message-ID: <45751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45751
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When you set `services.vmwareGuest.enable = true` on NixOS and then start a wayland display manager (in my case - sway) display autoscaling should be enabled (i.e. when you resize the VM window on VMWare it should stretch the display resolution out.)

That doesn't happen and when you try to run the `vmware-user-suid-wrapper` or `vmware-user` and instead you get the following error:

```
Xlib:  extension "VMWARE_CTRL" missing on display ":0".
```

### Steps to reproduce

1.) Enable `services.vmwareGuest.enable = true;`
2.) Rebuild `nixos-rebuild switch`
3.) Start sway (or alternative Wayland-Based DM)
4.) Start `vmware-user-suid-wrapper`
5.) See the error above.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.15, NixOS, 18.09pre149415.8395f9aa85e (Jellyfish)`
 - multi-user?: `yes`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45751
