From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for ZFS Systemd Mount generator
Date: Sun, 10 Aug 2025 00:59:00 +0000
Message-ID: <62644.c3172274125@nixpkgs.nixlore.dev>
In-Reply-To: <62644@nixpkgs.nixlore.dev>
References: <62644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62644#issuecomment-3172274125
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still not stale.

For now, the workaround that I use is to set `mountpoint` in disko (which results in a `fileSystems`) for any dataset needed by the initrd (e.g. `/var/log`, `/var/lib`, `/nix`, etc.) and I rely on `zfs-mount.service` to mount the rest. But this is redundant and painful if I forget to do this for any dataset that matters (e.g. if you forget `/var/log`, you'll end up with an inaccessible journal even though `journald` claims to be perfectly happy).

Why can't the `zfs-list.cache` file be generated on the fly in the initrd? The initrd is already running before any filesystems are mounted, so it shouldn't be too late to run the generator then.
