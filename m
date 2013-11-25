From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use Git Version of Grub
Date: Mon, 25 Nov 2013 02:22:32 +0000
Message-ID: <1213.c29173798@nixpkgs.nixlore.dev>
In-Reply-To: <1213@nixpkgs.nixlore.dev>
References: <1213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1213#issuecomment-29173798
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good, I was going to make some tests myself after I was satisfied I could get the initrd into working order. The problem I'm having right now is that the initrd isn't waiting long enough for my disks to come up so it fails to import the zpool. There is also the issue of the spl hostid but I'll get around to that after. Otherwise, a full on zfs setup works for / without a separate boot now.

I'm focusing on getting the os-specific/linux packages more up to date.
Change the initrd to use systemd instead of a basic shell script.
In the process create proper lvm / zpool / btrfs detection.

Afterward we should have pretty good filesystem support at boot.
