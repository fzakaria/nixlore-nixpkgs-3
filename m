From: "lostdj" <lostdj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't boot into NixOS
Date: Fri, 18 Dec 2015 11:55:39 +0000
Message-ID: <11788.c165762328@nixpkgs.nixlore.dev>
In-Reply-To: <11788@nixpkgs.nixlore.dev>
References: <11788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11788#issuecomment-165762328
X-GitHub-Login: lostdj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to play with some options.

Kernel boot argument `systemd.restore_state=0` as seen here: http://www.freedesktop.org/software/systemd/man/systemd-backlight@.service.html and here: https://wiki.archlinux.org/index.php/Backlight#systemd-backlight_service

`systemctl mask systemd-backlight@.service` gives something like `Failed: file already exists`, and `systemctl mask systemd-backlight.service` throws `Read-only filesystem`.

Commented out this line https://github.com/NixOS/nixpkgs/blob/1da87d40628c99081bac0a5d8b32c27123889826/nixos/modules/system/boot/systemd.nix#L102

It's 50/50 chance I'll be able to login, but then it still may freeze randomly or by changing display brightness manually. :(
