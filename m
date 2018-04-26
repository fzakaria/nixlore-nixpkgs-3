From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `azure-image` doesn't build with nixos-unstable-small
Date: Thu, 26 Apr 2018 23:59:07 +0000
Message-ID: <39581.c384823425@nixpkgs.nixlore.dev>
In-Reply-To: <39581@nixpkgs.nixlore.dev>
References: <39581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39581#issuecomment-384823425
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `switch_root` hangs? I added a bit of `set -x` to the `vm-run-stage{1,2}` scripts:

```
...
+ echo 'mounting Nix store...'
mounting Nix store...
+ mkdir -p /fs/nix/store
+ mount -t 9p store /fs/nix/store -o 'trans=virtio,version=9p2000.L,cache=loose'
+ mkdir -p /fs/tmp /fs/run /fs/var
+ mount -t tmpfs -o 'mode=1777' none /fs/tmp
+ mount -t tmpfs -o 'mode=755' none /fs/run
+ ln -sfn /run /fs/var/run
+ echo 'mounting host'"'"'s temporary directory...'
mounting host's temporary directory...
+ mkdir -p /fs/tmp/xchg
+ mount -t 9p xchg /fs/tmp/xchg -o 'trans=virtio,version=9p2000.L,cache=loose'
+ mkdir -p /fs/proc
+ mount -t proc none /fs/proc
+ mkdir -p /fs/sys
+ mount -t sysfs none /fs/sys
+ mkdir -p /fs/etc
+ ln -sf /proc/mounts /fs/etc/mtab
+ echo '127.0.0.1 localhost'
+ echo 'starting stage 2 (/nix/store/w4gk2prvisgmg4f0vr69ci8adxbwl1h0-vm-run-stage2)'
starting stage 2 (/nix/store/w4gk2prvisgmg4f0vr69ci8adxbwl1h0-vm-run-stage2)
+ exec switch_root /fs /nix/store/w4gk2prvisgmg4f0vr69ci8adxbwl1h0-vm-run-stage2 /nix/store/1z347yrqzf9kj00gp553pdyafx5p940p-azure-image

[hangs]
```
