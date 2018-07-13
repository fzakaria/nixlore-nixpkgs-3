From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NFS tests are broken
Date: Fri, 13 Jul 2018 13:27:10 +0000
Message-ID: <43473.c404833108@nixpkgs.nixlore.dev>
In-Reply-To: <43473@nixpkgs.nixlore.dev>
References: <43473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43473#issuecomment-404833108
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, I just thought I'd give it a try in case there is come compatibility issue. But an updated `nfs-utils` is a different beast. The clients don't work at all anymore once I update (which should probably be addressed). 

Says this even if I do a `$client1->succeed("mkdir /data")`. (May be that `startAll` is too quick)

```
client1# [    5.173563] mount[660]: mount.nfs: mounting server:/data failed, reason given by server: No such file or directory
```

It is interesting just because there is nothing in the kernel changelog that really messed with NFS specifically; mostly cifs and ext4 stuff.

Edit: The NFS share sits on top of ext4, I wonder if that causes it
Edit2: It may in fact be the ext4 changes in the kernel. It seems to see corruption now that was never the case in previous test runs:

```
client1# /dev/vda contains a file system with errors, check forced.
client1# /dev/vda: 213/32768 files (0.9% non-contiguous), 10169/131072 blocks
client1# [    1.245287] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
```

No idea why something would then try to kill PID 1...
