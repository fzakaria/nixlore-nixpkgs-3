From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X11 fails intermittently with linux 5.3
Date: Sat, 28 Sep 2019 16:38:59 +0000
Message-ID: <69862.c536205351@nixpkgs.nixlore.dev>
In-Reply-To: <69862@nixpkgs.nixlore.dev>
References: <69862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69862#issuecomment-536205351
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was not able to reproduce with `boot.kernelPackages = pkgs.linuxPackages_5_2;`.

Removing `boot.kernelParams = [ "i915.fastboot=1" ];` made it reproduce less often, maybe 20% instead of 80%.

I was also not able to reproduce if I removed `systemd.services.systemd-udev-settle.enable = false;`,  so that seems to confirm that it's a race condition of some kind.
