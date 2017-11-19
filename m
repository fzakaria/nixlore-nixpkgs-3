From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Laptop won't suspend, just locks up
Date: Sun, 19 Nov 2017 15:39:24 +0000
Message-ID: <31831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31831
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


[configuration.nix.txt](https://github.com/NixOS/nixpkgs/files/1485680/configuration.nix.txt)
[hardware-configuration.nix.txt](https://github.com/NixOS/nixpkgs/files/1485681/hardware-configuration.nix.txt)
[lshw.txt](https://github.com/NixOS/nixpkgs/files/1485682/lshw.txt)


## Issue description

When I close the lid on my new Dell laptop it doesn't properly suspend but instead the screen just goes blank, the keyboard backlight stays on, and the laptop becomes completely unresponsive. Note that the laptop fan remains on. Opening the laptop lid, pressing keys on the keyboard, or pressing the power button does not wake the laptop up.

When I first got the laptop suspend to ram did work. I hadn't tried suspending the laptop in some time but now when I try it no longer works. I don't have my entire nixos boot history available as I cleaned out old boot entries, so I can't find an old revision which works.

Of note is that the laptop is a dual boot with windows 10 and last time I checked suspend/resume worked on that. I also didn't bother to create a swap partition as the laptop has 16GB of ram so I cannot test the hibernate feature.

### Steps to reproduce
Either close the laptop lid, or select "Suspend to RAM" from the KDE system menu and the screen will go black, the keyboard backlight will remain on, and the laptop fan will remain on. The laptop will become completely unresponsive even when pressing the power button. A hard reboot is required.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.61, NixOS, 17.09.2034.78eed74497 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2034.78eed74497"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

I have attached some files which may be of use.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31831
