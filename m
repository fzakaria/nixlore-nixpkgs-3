From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raspberrypi-bootloader: support new firmware partition concept
Date: Sat, 06 Nov 2021 22:41:15 +0000
Message-ID: <67902.c962519259@nixpkgs.nixlore.dev>
In-Reply-To: <67902@nixpkgs.nixlore.dev>
References: <67902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67902#issuecomment-962519259
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this on my rpi4 installation, hoping that it would resolve the issue. Unfortunately, time seems to have passed this by:

- I had to set `boot.loader.uboot.enable` to `false`, in order to avoid an error message
- It generated files into `/boot`, even though my raspi boots from a partition mounted into `/boot/firmware`

I could confirm that the generated config had my added lines though.
