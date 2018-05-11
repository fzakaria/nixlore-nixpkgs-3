From: "Pauan" <Pauan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Completely freezes when shutting down / rebooting / logging out
Date: Fri, 11 May 2018 23:17:31 +0000
Message-ID: <40388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40388
X-GitHub-Login: Pauan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I had used NixOS for several months without any problems, however recently I've had quite a few nasty problems.

With a fresh installation of NixOS unstable, I cannot shutdown, reboot, or log out. When I attempt to do so, everything completely freezes:

1. The screen remains on the KDE desktop.

2. My mouse does not work.

3. My keyboard does not work (even the Numlock button on my keyboard does not work!)

4. In addition, the fan in my computer goes into super-high-speed mode (it makes a lot of noise).

I have tried waiting for hours, and it does not fix it. The only way to fix it is to do a hard shutdown (which is obviously not good at all!)

This problem does not happen with the Live CD or the VirtualBox image, it is only with a fully-installed system. In addition, I did not used to have this problem, so it is a regression.

I am using a laptop, and I don't think it's a configuration problem (a fresh configuration fails, and my old configuration also fails).

[Here are the `journalctl` logs from the time I attempted the shutdown until the hard shutdown.](https://gist.github.com/Pauan/2b65e4449755ec7dc02778ffee4b7373)

### Steps to reproduce

1. Install NixOS unstable.

2. Boot.

3. Shutdown / reboot / logout from the KDE start menu.

   Alternatively, use `shutdown now` or `reboot` in the TTY console.

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.39, NixOS, 18.09pre139651.6db7f92cc2a (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40388
