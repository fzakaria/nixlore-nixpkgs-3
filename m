From: "sonowz" <sonowz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live USB/DVD fails in UEFI mode
Date: Sat, 08 Feb 2020 14:45:57 +0000
Message-ID: <7132.c583742721@nixpkgs.nixlore.dev>
In-Reply-To: <7132@nixpkgs.nixlore.dev>
References: <7132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7132#issuecomment-583742721
X-GitHub-Login: sonowz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just failed installing NixOS 19.09 using USB stick.

Booting to USB immediately hangs with blank screen (with just one underbar character).

So I ran EFI Shell and manually selected rEFInd.efi to boot. Not sure if this is correct way.
Selecting NIXOS_ISO from rEFInd made boot sequence to show up, but got error `mount: mounting /dev/root on /mnt-root/iso failed: No such file or directory`.

I found [instruction](https://gist.github.com/chris-martin/4ead9b0acbd2e3ce084576ee06961000) as @aethelz did, and successfully installed NixOS.

FYI, here's my environment when I booted with Ubuntu 18.04 live CD:
- The USB stick was mounted in `/dev/sdb`.
- `/dev/sda` was mounted with SSD, which was used for additional storage device in previous machine (not formatted, ext4-only with no boot records)
