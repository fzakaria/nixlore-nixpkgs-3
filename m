From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_rpi: add support for 64-bit Raspberry Pi 3
Date: Sat, 22 Sep 2018 18:46:35 +0000
Message-ID: <46653.c423764997@nixpkgs.nixlore.dev>
In-Reply-To: <46653@nixpkgs.nixlore.dev>
References: <46653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46653#issuecomment-423764997
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just looked at my config and remembered that I had to add:
```
initramfs initrd followkernel
```
to `config.txt` to get it to boot. Once you get it booted, you can that line to `boot.loader.raspberryPi.firmwareConfig`.
