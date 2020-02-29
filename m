From: "Ferroin" <Ferroin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding mount options for swap
Date: Sat, 29 Feb 2020 19:08:54 +0000
Message-ID: <6603.c592983029@nixpkgs.nixlore.dev>
In-Reply-To: <6603@nixpkgs.nixlore.dev>
References: <6603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6603#issuecomment-592983029
X-GitHub-Login: Ferroin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On top of the case pointed out by @AleXoundOS of doing a oneshot discard of swap space on startup, there are some situations where there really isn't much of any performance impact.

As a simple example, I'm running NixOS in a VM, and the hypervisor translates TRIM/UNMAP/DISCARD commands into calls to fallocate() with the FL_PUNCH_HOLE flag on the host side. This ends up completing almost instantly due to how my storage stack is set up (and will in most cases where people are using file-backed VM disks), and more importantly, it can be queued on the VM side because it's on an emulated SCSI device. There's literally no measurable performance impact in this case, but there's a big impact on the host side in terms of simplifying space management.

Even ignoring use of virtualization, 90% of the performance issue for inline discards in general (not just for swap space) is due to most commodity hardware not being able to queue them, which results in them having about the same impact as an FUA request. Some hardware, however (notably most SCSI and NVMe devices) _can_ queue them, and they have very little impact on performance there.
