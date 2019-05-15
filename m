From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hardware.deviceTree: new module
Date: Wed, 15 May 2019 22:19:47 +0000
Message-ID: <60422.c492844880@nixpkgs.nixlore.dev>
In-Reply-To: <60422@nixpkgs.nixlore.dev>
References: <60422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60422#issuecomment-492844880
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested that the following configurations work on my Raspberry Pi (with the u-boot loader):

With `linuxPackages_4_19`:
- defaults
- `deviceTree.enable = true;`
- `linuxPackages_4_19` does *not* work with `deviceTree.base = pkgs.device-tree_rpi`. Should there be any checks for compatibility, or should we just document that setting `deviceTree.base` may give an unbootable system?

With `linuxPackages_rpi`:
- defaults
- `deviceTree.enable = true`
- `deviceTree.base = pkgs.device-tree_rpi` seems to be OK.
- the `w1-gpio1` overlay works, and my device is available (yay! that was the point of this for me)

Edit: The first time I tried `deviceTree.base` it I couldn't get SSH access, but when it restarted plugged into my monitor & keyboard it came up fine. Moved back to it's usual headless location it has worked since, without any changes, so I'm putting that one down to a network issue.
