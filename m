From: "galaxite" <galaxite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia Driver Failure on GeForce GTX 1050 Ti
Date: Wed, 01 Aug 2018 03:40:32 +0000
Message-ID: <44284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44284
X-GitHub-Login: galaxite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Attempting to start X on a dell xps 9570 laptop with a nvidia geforce 1050 Ti graphics card results in failure despite multiple attempts to fix the issue. In the `services.xserver.videoDrivers` section of configuration.nix, I have tried loading just nvidia, just intel, and both nvidia and intel. These all resulted in screen flickering with no x server. I have tried both the bumblebee and official nvidia PRIME solution to this problem described [here](https://nixos.wiki/wiki/Nvidia) in the wiki. These resulted in the system hanging when it attempts to start the display manager, still without seeming to start x server. I attempted to use the fix described by ambrop72 in issue #24711, but trying to rebuild nixos resulted in an error saying that `hardware.nvidia` wasn't found. Additionally, I've been having a problem where my system won't shut down because mdadm-shutdown.service hangs, and my snooping has led me to believe that this is also because the graphics card can't be shut off. I've attached my configuration.nix and hardware-configuration.nix in case they would be helpful; you can see some of my failed attempts at fixing the problem commented out by the xservices section.
[configuration.nix.txt](https://github.com/NixOS/nixpkgs/files/2247936/configuration.nix.txt)
[hardware-configuration.nix.txt](https://github.com/NixOS/nixpkgs/files/2247938/hardware-configuration.nix.txt)




### Steps to reproduce
Attempt to start X on NixOS using a dell xps 9570 laptop.


## Technical details

- system: x68_64-linux
- host os: Linux 4.14.59, NixOS, 18.09pre147696. 7c585235ff6 (Jellyfish)
- multi-user?: no
- sandbox: yes
- version: nix-env (Nix) 2.0.4
- channels(root): nixos-18.09pre147696. 7c585235ff6
- nixpkgs: /nix/var/nix.profiles/per-user/root/channels/nixos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44284
