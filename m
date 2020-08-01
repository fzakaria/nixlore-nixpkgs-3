From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raspberrypi-bootloader: support new firmware partition concept
Date: Sat, 01 Aug 2020 20:02:42 +0000
Message-ID: <67902.c667580308@nixpkgs.nixlore.dev>
In-Reply-To: <67902@nixpkgs.nixlore.dev>
References: <67902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67902#issuecomment-667580308
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this on a Raspberry Pi Zero W with `boot.loader.raspberryPi.uboot.enable = true` and it works.

I also added another commit that gets rid of the `boot.loader.raspberryPi.uboot.configurationLimit` option, and instead uses the config under `boot.loader.generic-extlinux-compatible`, which has that same option as well as others. This prevents unnecessary duplication of the options and allows more configuration.
