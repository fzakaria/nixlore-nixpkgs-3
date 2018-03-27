From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Tue, 27 Mar 2018 20:29:20 +0000
Message-ID: <22014.c376664284@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-376664284
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also playing with rpi3 and an aarch64 image. Almost everything seems to work out of the box.

I now to updated the `raspberrypifw` packet to see if I can get the camera working, but the change in firmware doesn't seem to be picked up.

After some analysis I figured found the options:

```
boot.loader.raspberryPi.enable = true;
boot.loader.raspberryPi.version = 3;
```

and from looking at the [source](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix) of the module I think it should copy the new firmware to the `/boot` partition. But it doesn't.

Does anybody know how the rpi3 firmware loading is supposed to work?
