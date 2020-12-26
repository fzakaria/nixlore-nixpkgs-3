From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LXD should have more tools in its path
Date: Sat, 26 Dec 2020 11:58:20 +0000
Message-ID: <31117.c751348917@nixpkgs.nixlore.dev>
In-Reply-To: <31117@nixpkgs.nixlore.dev>
References: <31117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31117#issuecomment-751348917
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `qemu-img` is missing as well:
```
$ lxc launch --vm images:archlinux/current
Error: Failed instance creation: Create instance from image: Failed reading image info "/var/lib/lxd/storage-pools/default/virtual-machines/sincere-eagle/root.img": Failed to run: qemu-img info --output=json /var/lib/lxd/images/ed08824e15dd8efc89afb9eba288f8417d2309c0bce7c7684ac160ece786034f.rootfs:i
```

But that still fails with "`/usr/share` not found" even if I add `qemu` to the path..
