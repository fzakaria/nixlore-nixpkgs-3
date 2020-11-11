From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is unable to boot when a disk fails to mount
Date: Wed, 11 Nov 2020 22:26:51 +0000
Message-ID: <32588.c725695984@nixpkgs.nixlore.dev>
In-Reply-To: <32588@nixpkgs.nixlore.dev>
References: <32588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32588#issuecomment-725695984
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently ran across this after switching a NixOS 19.09 system to a BTRFS RAID configuration.

I believe @ikervagyok figured this out correctly. It is purely a race condition. Specifically, the `btrfs device scan` in the stage-1 init script is sometimes running before all the devices are available because `udevadm settle` does not guarantee this (whether by error or design I do not know) as the stage-1 init writer expected.

I imagine all the messing around with kernel modules and versions doesn't address the actual problem. Rather it simply impacts timings a bit so the race conditions falls back on the side of working.

Throwing a 2s delay immediately in front of the `btrfs device scan with the following config options works pretty reliably for me
```
boot.initrd.postDeviceCommands = "sleep 2";
```
There is actually a `btrfs device ready` command that "wait[s] until all devices of a multiple-device filesystem are scanned and registered within the kernel module ... to provide a way for automatic filesystem mounting tools to wait before the mount", which is probably a pretty strong hint as to what a proper solutions should look like.
