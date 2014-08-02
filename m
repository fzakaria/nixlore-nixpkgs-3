From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Include optional bumblebee/optirun package in steam's "chrootenv.nix"
Date: Sat, 02 Aug 2014 13:34:12 +0000
Message-ID: <3434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3434
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steam is proprietary software and its installation is a bit weird.
The full explanation is here:
http://sandervanderburg.blogspot.nl/2013/09/composing-fhs-compatible-chroot.html
Is makes use of the following 2 packages:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/steam/steam.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/steam/chrootenv.nix

This works well for desktops but not for laptops with nvidia "optimus" technology.
The problem is that the program "optirun" (you get it by enabling "hardware.bumblebee.enable" in /etc/nixos/configuration.nix) is not included in the chroot environment.
Optirun is needed to get GPU acceleration in games.

I suspect that the "pkgs" variable in chrootenv.nix optionally needs "optirun", but I'm not sure.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3434
