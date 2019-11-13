From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libredirect: fix argument forwarding in `open*` functions
Date: Wed, 13 Nov 2019 00:07:32 +0000
Message-ID: <73266.c553175589@nixpkgs.nixlore.dev>
In-Reply-To: <73266@nixpkgs.nixlore.dev>
References: <73266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73266#issuecomment-553175589
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I'm not sure if I can write a good test that tests that `O_TMPFILE` is working.
The problem is that `O_TMPFILE` is filesystem-dependent.
From `man 2 open`:
> O_TMPFILE requires support by the underlying filesystem; only a subset of Linux filesystems provide that support.  In the initial implementation, support was provided in the ext2, ext3, ext4, UDF, Minix, and shmem filesystems.  Support for other filesystems has subsequently been added as follows: XFS (Linux 3.15); Btrfs (Linux 3.16); F2FS (Linux 3.16); and ubifs (Linux 4.9).

So either there is a guarantee that during test a file within supported filesystem can be created, or we test only if we can and silently fail if unsupported filesystem is used. In the later case I wonder if that counts as breaking reproducibility.
