From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: only try to remove non-overlayfs dirs
Date: Fri, 15 Apr 2016 13:33:08 +0000
Message-ID: <14720.c210465384@nixpkgs.nixlore.dev>
In-Reply-To: <14720@nixpkgs.nixlore.dev>
References: <14720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14720#issuecomment-210465384
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During `postMount` we get a mount table like:

```
none on / type tmpfs (rw,relatime)
none on /dev type tmpfs (rw,relatime)
none on /dev/shm type tmpfs (rw,relatime)
store on /nix/store type 9p (rw,relatime,dirsync,trans=virtio,version=9p2000.L,cache=loose)
none on /tmp type tmpfs (rw,relatime)
none on /run type tmpfs (rw,relatime,mode=755)
xchg on /tmp/xchg type 9p (rw,relatime,dirsync,trans=virtio,version=9p2000.L,cache=loose)
none on /proc type proc (rw,relatime)
none on /sys type sysfs (rw,relatime)
/dev/vda on /tmp/disk type ext2 (rw,relatime,errors=continue,user_xattr,acl)
overlay on /tmp/disk/mnt type overlay (rw,relatime,lowerdir=image/9942f7701da35c4afcf3ce391c045926de5f3547ac9b07341162a439bf135f0d/layer:image/f58d61a874bedb7cdcb5a409ebb0c53b0656b880695c14e78a69902873358d5f/layer,upperdir=layer,workdir=work)
none on /tmp/disk/mnt/dev type tmpfs (rw,relatime)
none on /tmp/disk/mnt/dev/shm type tmpfs (rw,relatime)
none on /tmp/disk/mnt/sys type sysfs (rw,relatime)
store on /tmp/disk/mnt/nix/store type 9p (rw,relatime,dirsync,trans=virtio,version=9p2000.L,cache=loose)
```

We unmount the final 4 directories and try to remove each one. We then try to remove mnt/nix which is mounted, but read-only, via the overlay mount.
