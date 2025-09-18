From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pool not being exported properly when using ZFS
Date: Thu, 18 Sep 2025 19:44:18 +0000
Message-ID: <24556.c3309376804@nixpkgs.nixlore.dev>
In-Reply-To: <24556@nixpkgs.nixlore.dev>
References: <24556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24556#issuecomment-3309376804
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > As far as I know, a ZFS pool is not supposed to be exported on shutdown or reboot. I believe it's supposed to be exported only when you need to move it between different machines.
> 
> [@wizeman](https://github.com/wizeman) It is not entirely clear to me why a ZFS pool is not supposed to be exported on shutdown. In my imagination, an OS is supposed to release all resources during a clean shutdown, so that the drives and partitions are ready for other OS sessions to access.
> 
> A common use case is accessing the ZFS pools from a live session of NixOS or another Linux distro supporting ZFS. It is weird that users have to do force-import even if previous shutdown is clean and everything is written.

Having a clean or unclean shutdown bears no consequence in whether a pool has to be force-imported or not. That's not what force-importing is for. Unclean shutdowns are not an issue for ZFS, since it will happily handle that issue transparently. 

As far as I understand, the pool import/export mechanism is simply a ZFS safeguard to prevent a pool from being imported on two systems at the same time, which would very likely corrupt the entire pool.

Once you import a ZFS pool, the pool becomes assigned to your OS installation. At this point, if sometime tries to use the same pool on another system, ZFS will say: wait a second, be careful, because this pool might still be active (in use) by another system. That is, you should never import the same ZFS pool on two systems at the same time. If you need to access the pool from another system, you are supposed to export the pool first (i.e. to unassign it from the current system), and then import it on the new system.

So if this safeguard is causing issues for you, you basically have two options: either you can export the pool before importing the pool on another system, or you can just force-import the pool on the new system (if you are sure it is not actively being used by the old system anymore).

So this is just a simple corruption prevention mechanism, nothing more. Again, if you are sure you are not using the pool from two systems at the same time, it should be safe to force-import the pool.

However, the typical usage for ZFS pools is to stay imported between reboots.
