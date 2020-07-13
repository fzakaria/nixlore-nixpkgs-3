From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can not rotate screen
Date: Mon, 13 Jul 2020 23:06:32 +0000
Message-ID: <87989.c657854834@nixpkgs.nixlore.dev>
In-Reply-To: <87989@nixpkgs.nixlore.dev>
References: <87989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87989#issuecomment-657854834
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So an update on this, now on unstable:
I still can not use these two drivers at the same time and rotate my screen.
I tried gnome with wayland and xorg, both just crash immediately when logging in and neither through kde settings nor with xrandr command can I turn the screen.

using a combination of `amdvlk` and `nvidia` I can't get X11 to start at all.

It seems that ubuntu and popos are also affected by this:

- https://gitlab.gnome.org/GNOME/gnome-control-center/-/issues/974
- https://bugs.launchpad.net/ubuntu/+source/nvidia-graphics-drivers-440/+bug/1874567
- https://github.com/pop-os/pop/issues/933

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.51, NixOS, 20.09pre234194.8d05772134f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre234194.8d05772134f"`
 - channels(kaine): `"home-manager-20.03, nixpkgs-unstable-20.09pre232864.55668eb671b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
