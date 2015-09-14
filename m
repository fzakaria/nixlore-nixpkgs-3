From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot mount ZFS filesystems as of ZFS 0.6.5 update
Date: Mon, 14 Sep 2015 07:15:44 +0000
Message-ID: <9850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9850
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of the ZFS update to 0.6.5 in commits 6727f767395b8da7700bc56694a51e13e7f07144 and 9cb93e7966414be2b7fe11bd361a6893463c7ea7, my system fails to mount ZFS filesystems with `invalid argument`. It does successfully import the pool, and running a scrub doesn't return any errors, I just can't mount any filesystems inside the pool.

This is somewhat problematic when I'm using a ZFS root. Reverting just those two changes on top of the current unstable channel causes ZFS to work fine.

I ran into the issue using the git version of zfs, @nathanielbaxter has the same problem running on the stable version of zfs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9850
