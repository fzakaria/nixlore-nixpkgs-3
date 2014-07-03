From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing ZFS on the initial boot
Date: Thu, 03 Jul 2014 01:37:22 +0000
Message-ID: <3125.c47857750@nixpkgs.nixlore.dev>
In-Reply-To: <3125@nixpkgs.nixlore.dev>
References: <3125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3125#issuecomment-47857750
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everytime I try using mdadm to RAID the `/boot` I name the metadisk `md0` instead of `md127` in your guide. However once I reboot, the `md0` disappears, and instead there's a `md127` inside `/dev`. Also `lsblk` shows md127 and no `md0`.

I read somewhere that md127 refers to a missing metadisk.

Are you seeing this? I just found it weird that in your guide, you actually named the metadisk as md127.

Oh I think I might know why. It must be the fd00 thing.
