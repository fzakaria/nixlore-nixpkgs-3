From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Wed, 01 Sep 2021 18:24:20 +0000
Message-ID: <54707.c910544085@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-910544085
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is another fun aspect of this: When building a NixOS config using ZFS a 2GB Raspberry PI 4, I kept getting an error like this, no matter how much space (swap) I allowed for the tmpfs (`/run/user/0`).
Turns out I wasn't running out of space, but rather out of inodes. The default size for `/run/user/*`is about 10% of RAM, and an inode limit that may (or may not) make sense for that size.

Changing the size of the tmpfs (`mount -o remount,size=XG /run/user/0`) does not change that inode limit.
An additional `nr_inodes=0` removes the limit and fixes the problem.

<https://www.kernel.org/doc/Documentation/filesystems/tmpfs.txt> lists some concerns for setting `nr_inodes=0`; I am not sure whether those also apply to a file system reserved for `root`.
If not, it may be best (at least for nix on NixOS) to just set `nr_inodes=0` for `/run/user/0` by default.

Otherwise, any solution to avoid (or warn about) running out of space should also consider running out of inodes (in case the target file system still uses a finite number of them).
