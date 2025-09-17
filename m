From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pool not being exported properly when using ZFS
Date: Wed, 17 Sep 2025 18:56:53 +0000
Message-ID: <24556.c3304201167@nixpkgs.nixlore.dev>
In-Reply-To: <24556@nixpkgs.nixlore.dev>
References: <24556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24556#issuecomment-3304201167
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I know, a ZFS pool is not supposed to be exported on shutdown or reboot. I believe it's supposed to be exported only when you need to move it between different machines.

@wizeman It is not entirely clear to me why a ZFS pool is not supposed to be exported on shutdown. In my imagination, an OS is supposed to release all resources during a clean shutdown, so that the drives and partitions are ready for other OS sessions to access.

A common use case is accessing the ZFS pools from a live session of NixOS or another Linux distro supporting ZFS. It is weird that users have to do force-import even if previous shutdown is clean and everything is written.

> See for example, the following email: http://git.net/ml/zfs-discuss/2011-06/msg00227.html

The link is broken and I found no shapshots in the Internet Archive Wayback Machine. Could you kindly provide a relevant link or another example?

Cc:
@amarshall
