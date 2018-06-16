From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Sat, 16 Jun 2018 16:32:49 +0000
Message-ID: <42087.c397823952@nixpkgs.nixlore.dev>
In-Reply-To: <42087@nixpkgs.nixlore.dev>
References: <42087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42087#issuecomment-397823952
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does "Started udev Wait for Complete Device Initialization." appear before or after "Starting Import ZFS pool" in your system log?

Before, almost instantly after kernel initialization. That just runs `udevadm settle`, which waits for the kernel and udev to finish setting up all devices that the system knows about *at that time*.

It doesn't work for HDDs, since many HDDs won't even try connecting to the bus until they've finished spinning up and initializing themselves. It's that process which takes ten seconds, and there's no way to know up-front how many such devices we're waiting for. For some larger systems it can take minutes, though in that case *hopefully* during POST -- it has been for every case I've seen.

The only way to improve on this would be to bake in a list of HDDs we should wait for, based on the zpool output at the time we build these scripts, and I'm hesitant to call that an improvement. For one thing, it'd fail if one of those HDDs has failed. The approach I implemented, though brute-force in a sense, should also count as robust.
