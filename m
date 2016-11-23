From: "pingberlin" <pingberlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to get latest grsecurity kernel on nixos-stable
Date: Wed, 23 Nov 2016 03:21:07 +0000
Message-ID: <20640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20640
X-GitHub-Login: pingberlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It doesn't seem to be possible to get the latest grsecurity kernel on the nixos-stable channel.
For running NixOS on servers, having the latest still maintained kernel with grsecurity-patches enabled is necessary.
(On desktops as well in my opinion.)
(By latest I mean the last mainline or last longterm kernel.)

I even tried configs from https://nixos.org/wiki/How_to_tweak_Linux_kernel_config_options
but did not find any working configuration to achieve this.

Is there any easy way to get the latest maintained kernel with grsecurity-patches on nixos-stable or is using a package override the most user friendly thing to do here?

---

With the following
```
security.grsecurity.enable = true;
```
I get this kernel:
```
Linux nixos 4.7.10-grsec #1-NixOS SMP Sat Oct 22 10:07:05 UTC 2016 x86_64 GNU/Linux
```
As far as I see this kernel is EOL.

---

With the following config:
```
boot.kernelPackages = pkgs.linuxPackages_latest;
security.grsecurity.enable = true; 
```
I get the following kernel without grsec:
`
Linux nixos 4.8.7 #1-NixOS SMP Thu Nov 10 15:39:23 UTC 2016 x86_64 GNU/Linux
`

### Steps to reproduce

set the following in *configuration.nix*:
```
boot.kernelPackages = pkgs.linuxPackages_latest;
security.grsecurity.enable = true; 
```
## Technical details

* System: (NixOS: `16.09.1032.6270733 (Flounder)`)
* Nix version: (nix-env (Nix) 1.11.4)
* Nixpkgs version: ("16.09.1032.6270733")

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20640
