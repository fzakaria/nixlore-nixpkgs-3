From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Live environment with nix store included in initrd
Date: Sat, 09 Apr 2016 21:31:38 +0000
Message-ID: <14538.c207855999@nixpkgs.nixlore.dev>
In-Reply-To: <14538@nixpkgs.nixlore.dev>
References: <14538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14538#issuecomment-207855999
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made some changes. Squashfs now mounts, but Stage 2 cannot be started because it cannot find init.

https://github.com/bobvanderlinden/nixpkgs/tree/cerana-test1

To build:

```
nix-build -A cerana_minimal nixos/release.nix
```

This results in the 3 files:

```
result/bzImage
result/initrd
result/kernelAppend
```

To run inside qemu:

```
qemu-system-x86_64 -kernel result/bzImage -initrd result/initrd -m 2G -nographic -serial mon:stdio -append "$(cat result/kernelAppend) console=ttyS0"
```

In stage 1 it has `/`, which is the contents of initrd and `/mnt-root`, which will be `/` for stage 2. It mounts squashfs from initrd into `/mnt-root/nix`. After that [stage-1-init.sh](https://github.com/NixOS/nixos/blob/master/modules/system/boot/stage-1-init.sh#L372) will switch_root into `/mnt-root` and execute the stage 2 init script.

The problem is (I think) that `switch_root` deletes all files from its current root (from initrd). That means the squashfs file will also be deleted. I don't know for sure whether this is the case, but somehow it doesn't find init of stage 2. That made me think, why not skip squashfs and put everything in initrd directly? That way switch_root isn't necessary anymore.

Not sure whether this is the case, but I couldn't figure it out yet.
