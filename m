From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Changing KDE -> XFCE bricks installation
Date: Mon, 14 Mar 2016 23:29:03 +0000
Message-ID: <13927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13927
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: (run `uname -a`)

Linux nixos 3.18.26 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

15.09.1113.23395c4 (Dingo)
- Nix version: (run `nix-env --version`)

nix-env (Nix) 1.10
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"15.09.1113.23395c4"
## Describe your issue here

Attempted to install XFCE as the default desktop environment according to the instructions given here: https://nixos.org/wiki/Xfce.
### Expected result

XFCE would be properly installed and launched on next login.
### Actual result

Machine spontaneously restarts and deletes the demo user.
### Steps to reproduce

Download and install the 64-bit VirtualBox appliance. Launch. Add `services.xserver.desktopManager.xfce.enable = true;` to `/etc/nixos/configuration.nix`. Run `sudo nixos-rebuild switch`.

Then everything breaks. Reboots without a desktop manager. The demo/demo login no longer works.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13927
