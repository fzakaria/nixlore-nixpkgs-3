From: "petersjt014" <petersjt014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use F2FS instead of ext4 in SD card images
Date: Mon, 24 Dec 2018 00:59:45 +0000
Message-ID: <42242.c449673364@nixpkgs.nixlore.dev>
In-Reply-To: <42242@nixpkgs.nixlore.dev>
References: <42242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42242#issuecomment-449673364
X-GitHub-Login: petersjt014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's [a nixfile](https://gist.github.com/petersjt014/121250e4eb99c0f5ef8b2094cac76795) I wrote with @samueldr 's help that uses f2fs as the root filesystem. I ignored the resizing stuff and the [extra drivers](https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi) for now. I haven't written it to a card for a live test yet but it **does** fully eval and build the image.

Edit: did live test, it bootloops. Gonna need some help with that one.

Also, just remembered that F2FS can't be shrunk, so expanding by default wouldn't leave room for swap etc. Maybe expanding to a fixed size/fraction of available size would be better?

There are some other flash friendly filesystems worth looking at too, including Nilfs and Bcachefs.
