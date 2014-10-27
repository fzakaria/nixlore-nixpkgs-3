From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.tmpSize option to adjust tmpfs size at /tmp
Date: Mon, 27 Oct 2014 03:38:27 +0000
Message-ID: <4593.c60547297@nixpkgs.nixlore.dev>
In-Reply-To: <4593@nixpkgs.nixlore.dev>
References: <4593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4593#issuecomment-60547297
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I did some more research on the whole tmp on tmpfs and related stuff.

Here is detailed debates and discussions that have occurred:
- https://fedorahosted.org/fesco/ticket/940
- http://rwmj.wordpress.com/2012/09/12/tmpfs-considered-harmful/
- http://linuxpoison.blogspot.com.au/2009/10/how-to-tune-swap-setting-on-linux-for.html?m=1

My speculative conclusions are:

According to what I read, everything in `tmpfs` goes into memory. When you exhaust the memory limit, you start forcing the machine to start using swap. However the swap algorithm does not swap out the stuff inside tmpfs, it could swap out process/application memory, or it could swap out other disk cache, there's no preference for the stuff in tmpfs. All of this is controlled by the `vm.swappiness` setting. High numbers mean the system prefers swapping out process memory, low numbers means it prefers swapping out disk cache. This is why when you exhaust tmpfs, it could result in a slowdown of the OS in other areas @bluescreen303 

If we could make the swapping algorithm specifically swap out tmpfs when tmpfs's ram is swapped out, then everything should be fine. It would be like a tmp that uses RAM at first, and then defaults on disk. That would probably be an improvement over the semantics of tmp, and is probably what most people expect. Unfortunately that doesn't happen.

However I am still unclear how this works out when tmpfs has a percentage limit of 20/30% and then you exhaust tmpfs, but when there is still RAM available, what exactly gets swapped...? I think that it would have to be the files inside tmpfs. Since if any of the other parts (disk cache and process memory) gets swapped, that wouldn't resolve the exhaustion of the tmpfs limit.

So tmpfs is still great when you haven't exhausted the tmpfs limit or when you haven't exhausted the memory. When it starts swapping, then there's no real control over what is getting swapped. I don't even know if the stuff inside tmpfs is considered process memory or disk cache.

There's also an argument from rjones that filesystems already cache things in memory, so why not just use the filesystem as a backing for tmpfs. However the benchmarks on the fedora ticket demonstrates that tmpfs is still faster than disk cache.

My plan of attack now is either of these 2:
1. Consider moving Nix build directory to `/var/tmp`, due to the fact that builds can use massive amounts of files, and that builds should probably survive restarts. `/tmp` is not meant for such a use case. Retain tmpfs for tmp. You can do this by setting TMPDIR environment variable for nix-build/nix-instantiate/nix-env. I would prefer for this to be a specific setting inside Nix though, as it would make it much easier!
2. Consider using ZFS dataset for `/tmp` instead of `tmpfs`. ZFS uses ARC cache and can also use L2CACHE. So therefore given the proper dataset tuning in ZFS, this could allow ZFS backed tmp to reach similar performance to tmpfs backed TMP, while still allowing flexible storage inside tmp. ARC memory has lower priority than any other memory (its separate from the kernel disk cache), which means storing big stuff inside zfs backed tmp would not cause it to swap, but just  default on disk which I think is more desirable. That being said, I haven't tried this option so I don't have hard benchmarking numbers. (This also has the advantage that you can't crash overflowing both memory and swap).

Tuning swap is of course a different story. The key here is to avoid the need to swap regardless of how we use tmp, because swap cannot be controlled adequately.

(As a side note: swap can also be tuned when you have a fast disk and slow disk, and you should set the fast disk swap to a higher priority than the slow disk swap.)

Also mounting tmp on tmpfs needs to be done via the fileSystems setting not Systemd mount settings. That way it's available on boot. (This PR would need to be changed).
