From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EC2 instance root partition should fill all the available space
Date: Fri, 28 Apr 2023 21:42:22 +0000
Message-ID: <39589.c1528123031@nixpkgs.nixlore.dev>
In-Reply-To: <39589@nixpkgs.nixlore.dev>
References: <39589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39589#issuecomment-1528123031
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross posting from #22211

For my teams configuration we are seeing the boot disk size automatically grow from the snapshot size of 3gb to our configured EBS size of 40gb

Here are some dmesg logs:

```
[    0.534760] GPT:Alternate GPT header not at the end of the disk.
[    1.810611] stage-1-init: [Fri Apr 28 20:53:29 UTC 2023] checking /dev/disk/by-label/nixos...
[    1.813888] stage-1-init: [Fri Apr 28 20:53:29 UTC 2023] [fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/disk/by-label/nixos
[    2.149314] stage-1-init: [Fri Apr 28 20:53:30 UTC 2023] resizing /dev/disk/by-label/nixos...
[   31.169463] stage-1-init: [Fri Apr 28 20:53:59 UTC 2023] Resizing the filesystem on /dev/disk/by-label/nixos to 10423291 (4k) blocks.
[   31.170949] stage-1-init: [Fri Apr 28 20:53:59 UTC 2023] The filesystem on /dev/disk/by-label/nixos is now 10423291 (4k) blocks long.
[   31.171956] stage-1-init: [Fri Apr 28 20:53:59 UTC 2023] mounting /dev/disk/by-label/nixos on /...
```

Looks like `autoResize` is configured by default in the amazon image module and working as expected:
https://github.com/NixOS/nixpkgs/blob/358a179550508bf2dafdf1657a94b7f65d91c4bf/nixos/modules/virtualisation/amazon-image.nix#L35

I think this issue is good to be closed unless you're still having this issue

Thanks @sarcasticadmin for helping with this 🥳
