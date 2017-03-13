From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Only one monitor is working when one is plugged into CPU (Intel) the other into GPU (AMD)
Date: Mon, 13 Mar 2017 23:10:40 +0000
Message-ID: <23744.c286272266@nixpkgs.nixlore.dev>
In-Reply-To: <23744@nixpkgs.nixlore.dev>
References: <23744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23744#issuecomment-286272266
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how about defining multiple xorg-drivers? (`radeon`/`fglrx`/... the appropriate amd driver)
proprietary blobs in kernel drivers?
new/other kernel? kernel command-line parameters for modules (similar to `modprobe.d`)

probably some combination of these options could help you:

```
boot.kernelModules = [ "radeon" ];
boot.kernelPackages = pkgs.linuxPackages_4_XX;
hardware.enableAllFirmware = true;
services.xserver.videoDrivers = [ "intel" "radeon" ];
boot.kernelParams = [ "radeon.XXXXX=1" ]
```

greetings, iker
