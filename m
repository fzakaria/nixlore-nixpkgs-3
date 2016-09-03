From: "apriori" <apriori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel panic: nixos 16.03 (also 16.09 pre) minimal, livecd 64bit while starting systemd-udevd
Date: Sat, 03 Sep 2016 08:38:17 +0000
Message-ID: <17735.c244534763@nixpkgs.nixlore.dev>
In-Reply-To: <17735@nixpkgs.nixlore.dev>
References: <17735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17735#issuecomment-244534763
X-GitHub-Login: apriori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, as far as I can tell now, it was caused by acpi. So I launched the image with acpi=off and nomodeset and finally managed to install nixos. Weird enough, after intstalling acpi=off is no longer needed (would have been a deal breaker anyway, still, just for installing it was ok).
So far most is working, although I didn't try bluetooth yet. Modesetting seems to have a race condition with booting X (in gnome 3) sometimes working and sometimes not. If it fails, the screen will turn black on modesetting and a reboot is needed.
