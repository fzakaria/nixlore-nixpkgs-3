From: "adz21c" <adz21c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam Controller unable to pair
Date: Fri, 29 Jan 2016 13:43:46 +0000
Message-ID: <10646.c176760683@nixpkgs.nixlore.dev>
In-Reply-To: <10646@nixpkgs.nixlore.dev>
References: <10646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10646#issuecomment-176760683
X-GitHub-Login: adz21c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had some success. I think the problem might be an issue with udev. I identified the controller on /dev/bus/usb (using lsusb) and applied 666 permissions. After this the controller seems to be able to pair and function as a mouse etc. My understanding is this is exactly what `SUBSYSTEM=="usb", ATTRS{idVendor}=="28de", MODE="0666"` should be doing for me. I returned the permissions to their previous state (and tested via reboots) and executed `sudo udevadm trigger` and sure enough the permissions were changed as required. I assume this also applied the other udev rules @domenkozar mentioned in an earlier post but I don't really know how to confirm this. The question then is why udev is not applying the rules specified automatically? I've tested with booting, `nixos-rebuild switch` and plugging in the device, the permissions are never applied. I removed the extraRules and attempted `udevadm trigger` then no permissions were applied, so it is definitely using the extraRules when `udevadm trigger` is called. How does this progress from here?
