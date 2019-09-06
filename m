From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Fri, 06 Sep 2019 15:46:47 +0000
Message-ID: <63720.c528908077@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-528908077
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, note that [this wiki page](https://nixos.wiki/wiki/NixOS_on_ARM) has a config template suggesting to add `cma=32M` to `boot.kernelParams` on a RPi3 for the virtual console to work.

Note that if you do that on a RPi4 with the full 4G of RAM, the USB ports will be disabled (however, they will work if you limit RAM to 3G or less).

If you want to make full use of the 4G of RAM and the USB ports, you either need to remove this kernel parameter or increase it to at least `64M` (which is the default on a RPi4 if you don't set any value).

I added a comment to the template, although I'm not sure if that's enough of a warning.
