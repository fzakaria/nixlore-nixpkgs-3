From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add libinput xorg configuration for mouse pointers (in addition to touchpad).
Date: Fri, 21 Jun 2019 21:01:37 +0000
Message-ID: <63633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63633
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
There doesn't currently seem to be a way to set the mouse pointer speed and acceleration profile for mouse pointers (other than `services.xserver.extraConfig`). For touch pads, we already have `services.xserver.libinput.accelSpeed` and related options. The xorg config this generates chooses to only apply to touchpads. [source](https://github.com/NixOS/nixpkgs/blob/ea18186b4acae88832baa35caa95d95449c0ede0/nixos/modules/services/x11/hardware/libinput.nix#L215)


### Proposed Solution
From what I've seen, it seems like libinput is the correct way to set the mouse speed on linux. We should make options so that we can set these for mouse pointers as well.

We can add an additional option to libinput, called `pointerType`, which will allow you to set if the options will be applied to a pointer or to a touchpad (and later extended if there are other filters that we need).

This will not allow someone to set the speed differently for a mouse pad and pointer on the same computer (e.g. If you have a laptop and you want your usb mouse and touchpad, you cannot set both). I think this could be extended into that later.


### Steps to reproduce
N/A (missing functionality)


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.52, NixOS, 19.03.172927.30a82bba734 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(tom): `"unstable-19.09pre182717.b58ada326aa"`
 - channels(root): `"nixos-19.03.172927.30a82bba734, unstable-19.09pre182717.b58ada326aa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63633
