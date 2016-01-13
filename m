From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm : QtQuick is not installed
Date: Wed, 13 Jan 2016 13:24:33 +0000
Message-ID: <12132.c171288510@nixpkgs.nixlore.dev>
In-Reply-To: <12132@nixpkgs.nixlore.dev>
References: <12132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12132#issuecomment-171288510
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://wiki.archlinux.org/index.php/improve_boot_performance
A systemd boot chart is a nice way to see the duration and order of each systemd unit.
Then using that information you can "tune" units so that they start or do not start before or after another unit.

I guess because systemd is self optimising; that sometimes it starts the display manager unit a fraction too early because it has not been told to wait for the xserver. Or something like that.
It reminds me of why the developers want kdus in the kernel.
