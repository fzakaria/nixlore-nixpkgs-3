From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot mount ZFS filesystems as of ZFS 0.6.5 update
Date: Tue, 15 Sep 2015 07:34:43 +0000
Message-ID: <9850.c140306220@nixpkgs.nixlore.dev>
In-Reply-To: <9850@nixpkgs.nixlore.dev>
References: <9850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9850#issuecomment-140306220
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran a test to try and replicate the breakage and it seems to be
working fine for me. I created a pool called test on a single disk. Set the
mountpoint to legacy. Then added a filesystems entry for that mountpoint.
At bootup it looks like it was mounted successfully and present with the
file i added prior to rebooting. This is using 0.6.5 on kernel 4.2.

On Mon, Sep 14, 2015 at 12:15 AM Alexei Robyn notifications@github.com
wrote:

> As of the ZFS update to 0.6.5 in commits 6727f76
> https://github.com/NixOS/nixpkgs/commit/6727f767395b8da7700bc56694a51e13e7f07144
> and 9cb93e7
> https://github.com/NixOS/nixpkgs/commit/9cb93e7966414be2b7fe11bd361a6893463c7ea7,
> my system fails to mount ZFS filesystems with invalid argument. It does
> successfully import the pool, and running a scrub doesn't return any
> errors, I just can't mount any filesystems inside the pool.
> 
> This is somewhat problematic when I'm using a ZFS root. Reverting just
> those two changes on top of the current unstable channel causes ZFS to work
> fine.
> 
> I ran into the issue using the git version of zfs, @nathanielbaxter
> https://github.com/nathanielbaxter has the same problem running on the
> stable version of zfs.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9850.
