From: "pille" <pille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [feature request] render additional grub loopback.cfg on live ISO
Date: Wed, 28 Aug 2019 14:25:48 +0000
Message-ID: <67627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67627
X-GitHub-Login: pille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
loopback.cfg is a "standard", that suggests ISO media having a special file embedded, that is a snippet of a grub config, which can be included by the grub.cfg running on the host.

that way you can put ISO images on your boot partition and boot them without having to figure out the details like where the kernel  or initramfs is inside the ISO.

it's documented here: http://www.supergrubdisk.org/wiki/Loopback.cfg

## Motivation ##
* easy mode to try out NixOS without handling external media (DVD/USB)
* my usecase is handing my crypted device to other people (unencrypted boot part with ISOs)
  * they can't access my data
  * they are not persistent on my system
* just add a file: (nearly) no chances to break something
* easy to implement: you generate your bootloader config already. just add another one.

for reference, here's my post from the mailing-list, a couple of years ago: https://nixos.org/nix-dev/2015-December/018939.html
hoping @Lassulus will pick it up, as we talked yesterday.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67627
