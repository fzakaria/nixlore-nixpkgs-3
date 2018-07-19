From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS root pool import in initrd slow - 2 min 25 secs
Date: Thu, 19 Jul 2018 19:17:42 +0000
Message-ID: <43797.c406385381@nixpkgs.nixlore.dev>
In-Reply-To: <43797@nixpkgs.nixlore.dev>
References: <43797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43797#issuecomment-406385381
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did now try again with `boot.debug1devices` and entered the command `zpool import -d /dev/disk/by-id -N -f tankSubi` immediately after dropping to shell and pool import took about 2-3 seconds.

After that I rebooted again and let normal initrd run it's course and I had again that 2m23s wait period.
