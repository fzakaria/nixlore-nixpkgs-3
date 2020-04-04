From: "leonardp" <leonardp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Sat, 04 Apr 2020 10:22:00 +0000
Message-ID: <82455.c609007811@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-609007811
X-GitHub-Login: leonardp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using the following unmodified image:
> 
>     * https://hydra.nixos.org/build/115752495

to get a proper serial output from this image using a pi 3b+ i needed to:
edit the "APPEND" parameter in NIXOS_SD/boot/extlinux/extlinux.conf so that the
only console argument is
```
console=ttyS1,115200n8
```
without doing that, the serial console stops it's output after  "Starting Kernel".
i also disabled the bluetooth overlay by adding `dtoverlay=disable-bt` to FIRMARE/config.txt
however i don't think that is strictly necessary

plugging in HDMI before booting works but plugging it in after booting gave "Input not Supported".
