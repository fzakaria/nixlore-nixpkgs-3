From: "mebubo" <mebubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Sun, 28 Jun 2020 00:20:00 +0000
Message-ID: <82455.c650654111@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-650654111
X-GitHub-Login: mebubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still reliably get a working display output after boot if I cool the board down to below ~18°C prior to boot, and no display output past "Starting kernel..." if the board is warmer than that at boot time %)

I compared dmesg in the 2 cases and there are multiple entries like this in the failure case but not in the success case:

```
bcm2835-power bcm2835-power: Timeout waiting for grafx power OK
```

It seems like it has to do with the upstream switching from a firmware-based driver to bcm2835-power in 5.1: https://github.com/raspberrypi/linux/issues/3046

The revert https://github.com/raspberrypi/linux/issues/3046#issuecomment-607982630 seems to be applied upstream in 5.8-rc1 and 5.7.6. 

Unfortunately, at the moment 5.7 completely hangs at boot on my 3B+ (green LED stops flashing) (but for now I only tried 5.7._4_, the latest in nixos-unstable).
