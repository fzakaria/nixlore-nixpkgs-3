From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Thu, 10 Dec 2020 14:34:03 +0000
Message-ID: <63720.c742558439@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-742558439
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally got it working! The core dumping of the Xserver seems to be unrelated to the RPi GPU problems. Using a newer version of Xserver (1.20.10, the newest version in nixos) it works. But currently at least ssdm and lightdm are not build for aarch64 from the current unstable because of #106558. 

However, overriding psautohint everything works so far using the overlay device-tree from the 1.20200601 firmware. This is done in the following way:
1. Place the `vc4-fkms-v3d.dtbo` in `/boot/overlays/`
2. add `dtoverlay=vc4-fkms-v3d` to `boot.raspberryPi.firmwareConfig`

Still the next step should be to bump the version of linux-rpi. When again firmware and kernel have the same versions all this should not be necessary any more and the simple solution is sufficient (https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-741335632)
