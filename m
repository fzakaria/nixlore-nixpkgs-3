From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mount points are not created automatically on `nixos-rebuild switch`
Date: Mon, 11 May 2020 11:07:18 +0000
Message-ID: <87291.c626635734@nixpkgs.nixlore.dev>
In-Reply-To: <87291@nixpkgs.nixlore.dev>
References: <87291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87291#issuecomment-626635734
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@glasserc [`systemd.mount#Where=`](https://systemd.network/systemd.mount.html#Where=) says the location is created.

Above Nix code creates the `/etc/fstab` entry, and [`systemd-fstab-generator`](https://systemd.network/systemd-fstab-generator.html) should translate `/etc/fstab` to `.mount` units:
> systemd-fstab-generator is a generator that translates /etc/fstab (see fstab(5) for details) into native systemd units early at boot and when configuration of the system manager is reloaded. This will instantiate mount and swap units as necessary.

We might not relead the system manager if only mountpoints are updated. After switching, do you see the new `.mount` unit? Does a `systemctl start ….mount` work?

Maybe it's also just the `mount` binary doesn't produce these directories…
