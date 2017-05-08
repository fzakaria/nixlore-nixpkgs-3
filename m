From: "liamwigney" <liamwigney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: The option `services.gnome3.gnome-disks' defined in `/etc/nixos/configuration.nix' does not exist.
Date: Mon, 08 May 2017 04:04:29 +0000
Message-ID: <25606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25606
X-GitHub-Login: liamwigney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm quite new to Nix and NixOS so I might be missing something/
I have
`services.xserver.displayManager.gdm.enable = true;`
`services.xserver.desktopManager.gnome3.enable = true;`
in my config to install gnome but I realised it doesn't come with gnome-disks.
Checking the repo I see that there is a service that you can enable that sets it up and it should be on by default. However for some reason it isn't and I can't seem to set it manually.
I'm trying `  services.gnome3.gnome-disks.enable = true;` but that's what's causing the error.

I can install via environment.systemPackages but it doesn't seem as clean and I'd like to sort it out.

### Steps to reproduce

Have a default configuration.nix with
`services.xserver.displayManager.gdm.enable = true;`
`services.xserver.desktopManager.gnome3.enable = true;`
 `  services.gnome3.gnome-disks.enable = true;`

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
NixOS
* Nix version: (run `nix-env --version`)
1.11.9
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
17.09pre106916.c5badb123a
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
Nope

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25606
