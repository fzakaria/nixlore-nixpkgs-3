From: "madorian" <madorian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcec fails to communicate via HDMI-CEC on Raspberry Pi 3B
Date: Sat, 13 Apr 2024 21:19:42 +0000
Message-ID: <88299.c2053763985@nixpkgs.nixlore.dev>
In-Reply-To: <88299@nixpkgs.nixlore.dev>
References: <88299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88299#issuecomment-2053763985
X-GitHub-Login: madorian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, thanks; now it compiles with this: 
```
  nixpkgs.overlays = [
    (self: super: {
      libcec = super.libcec.override { withLibraspberrypi = true; };
    }
    )
  ];

```
```
$ cec-client --info
libCEC version: 6.0.2,  compiled on 1980-01-01 00:00:00 by nixbld on Linux 6.8.0-rc5 (aarch64), features: P8_USB, DRM, P8_detect, RPi
```

, but it doesn't really work;) It's super slow to output anything in the terminal and I get Segmentation Fault. 

It's [this](https://github.com/Pulse-Eight/libcec/issues/476) issue, it seems. I have the HDMI port closest to the power plug, so it's not that that's causing it. 

I have an older kernel
```
$ uname -a
Linux pi 6.6.6 #1-NixOS SMP Mon Dec 11 09:40:17 UTC 2023 aarch64 GNU/Linux
```

Not really sure why it's that old, cause I have this: 

```
  boot.kernelPackages = pkgs.linuxPackages_testing;
```
