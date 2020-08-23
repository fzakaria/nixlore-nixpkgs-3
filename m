From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sun, 23 Aug 2020 15:44:11 +0000
Message-ID: <63720.c678789715@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-678789715
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `dtparam=sd_poll_once=on` to `/boot/config.txt`, as described here https://github.com/raspberrypi/linux/issues/3092 fixes the logspam, which happens when there is no SD card plugged in. I wonder if this is something the Nix support should provide; it's something that happens when booting from USB or from network.
