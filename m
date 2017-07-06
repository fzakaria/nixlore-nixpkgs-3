From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adding undetected screen resolution is broken in nixos-unstable
Date: Thu, 06 Jul 2017 11:05:38 +0000
Message-ID: <27168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27168
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have some hardware where the correct screen resolution is not detected.
I've been able to work around that by doing:
```
xrandr --newmode "1920x1080_60.00"  173.00  1920 2048 2248 2576  1080 1083 1088 1120 -hsync +vsync
xrandr --addmode VGA-0 1920x1080_60.00
xrandr --output VGA-0 --mode 1920x1080_60.00
```
After an upgrade to nixos-unstable, that leads to a screen where the image is too high up, and cut off on the right.
IOW: the bottom and right side of my screen are black.

Can anyone help me find out if this is a NixOS bug, or an upstream bug?
Any hints for further troubleshooting are also appreciated.

@bkchr @IreneKnapp @eqyiel
A quick github search suggests you also have hardware that does not detect the right resolution.
Are any of you on nixos-unstable?
Are you having issues?

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
17.09pre110213.01c3847b9c (Hummingbird)
* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.11
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"17.09pre110213.01c3847b9c"

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27168
