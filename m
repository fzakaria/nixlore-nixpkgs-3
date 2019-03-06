From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stage-2-init: directory contains user files. Symlinking may fail.
Date: Wed, 06 Mar 2019 11:46:03 +0000
Message-ID: <56932.c470077735@nixpkgs.nixlore.dev>
In-Reply-To: <56932@nixpkgs.nixlore.dev>
References: <56932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56932#issuecomment-470077735
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I boot from usb-stick and mound the disk, am I expect to see empty /etc

No.  `/etc` remains populated (For the exact reason it not only contains symlinks to the `/nix/store`, but also user configuration).  The symlinks aren't removed when shutting down. However, during  profile activation,  (Which happens during boot),  `setup-etc.pl` is called.


 To give an overview how boot works, this is the stage-2 script:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-2-init.sh

it sets up mounts, and then it calls: `$systemConfig/activate`,  which is the profile activation script.
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-2-init.sh#L131

The activation script is built up by the collection of `NixOS` modules. For example, the mentioned `environment.etc` module adds the `setup-etc.pl` script to the `activation` script here:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/etc/etc.nix#L153-L158

causing  `/etc` to be populated with the current profile on boot
