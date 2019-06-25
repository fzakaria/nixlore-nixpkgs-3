From: "duckfullstop" <duckfullstop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Tue, 25 Jun 2019 15:05:12 +0000
Message-ID: <63720.c505486676@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-505486676
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a definitely-not-impulsive trek to Cambridge yesterday, myself and @nekomimiscience both have Pi 4 4GB's as of yesterday and we can spend some time writing / testing some stuff to get these working properly.

From her experimentation yesterday night, the current kernel shipped with the aarch64 image does not boot, but fudging it by copying the kernel from the new official image (which is now based on debian/buster) at least gets the system to start.

We'll probably need to bring over some of the kernel patches from their fork (see [here](https://github.com/raspberrypi/linux/search?q=BCM2711&unscoped_q=BCM2711) for a summary, though it'll probably involve quite a lot of the stuff committed on June 21st [here](https://github.com/raspberrypi/linux/commits/rpi-5.2.y?after=0fe83fe75e69ba9ddf8242b6cd8baec5cd928fe2+279)), then it will probably be a case of just pulling the firmware Pi3B+ style. Should we be mainlining these patches onto the main kernel tree here, or would it be saner to have a separate package?
