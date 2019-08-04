From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Sun, 04 Aug 2019 07:51:23 +0000
Message-ID: <65802.c517982069@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-517982069
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't understand why native malloc should fail.  Global limits doesn't seem likely.
I suspected hitting _overcommit_ limit even though there was plenty free memory, but according to the `hs_err_pid${PID}.log` files there's roughly 20G left in that metric at the moment of crash, and I also ran a script printing the data every second and the reserve never goes significantly below that.

Now, cgroups are my best suspect.
```
$ cat /sys/fs/cgroup/memory/system.slice/nix-daemon.service/memory.memsw.max_usage_in_bytes
16734593024
$ cat /sys/fs/cgroup/memory/system.slice/nix-daemon.service/memory.max_usage_in_bytes
16734593024
```
with [docs](https://www.kernel.org/doc/Documentation/cgroup-v1/memory.txt) saying
```
memory.limit_in_bytes		 # set/show limit of memory usage
memory.memsw.limit_in_bytes	 # set/show limit of memory+Swap usage
```
... now 16G apparently is never used by the group (in terms of RSS at least), but it might be possible that overcommit limit is hit within the cgroup (but I don't know how that combination works), if the JVM and/or other processes in there are aggressive with that (allocating lots of memory from OS even though not needing it).

Still, I don't understand why the nix-daemon group should get this particular limit (by default); this system currently has much more available: 32G RAM + 16G zram swap.
