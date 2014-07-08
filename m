From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent tests failure due to X server not starting
Date: Tue, 08 Jul 2014 21:49:07 +0000
Message-ID: <3214.c48403902@nixpkgs.nixlore.dev>
In-Reply-To: <3214@nixpkgs.nixlore.dev>
References: <3214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3214#issuecomment-48403902
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I suspect that broke X driver for the VM used for tests.

```
machine# [ 22.108402] display-manager-start[1651]: (II) Loading /nix/store/jskzrrmdjry07qvnbj4c4i68yl690aiv-xf86-video-vesa-2.3.3/lib/xorg/modules/drivers/vesa_drv.so
machine# [ 22.111104] display-manager-start[1651]: (II) Module vesa: vendor="X.Org Foundation"
machine# [ 22.112721] display-manager-start[1651]: compiled for 1.14.6, module version = 2.3.3
machine# [ 22.114388] display-manager-start[1651]: (II) VESA: driver for VESA chipsets: vesa
machine# [ 22.115969] display-manager-start[1651]: (++) using VT number 7
machine# [ 22.117385] display-manager-start[1651]: vesa: Ignoring device with a bound kernel driver
machine# [ 22.119094] display-manager-start[1651]: (WW) Falling back to old probe method for vesa
machine# [ 22.120747] display-manager-start[1651]: (EE) Screen 0 deleted because of no matching config section.
machine# [ 22.122626] display-manager-start[1651]: (EE) Device(s) detected, but none match those in the config file.
machine# [ 22.124644] display-manager-start[1651]: (EE)
machine# [ 22.125729] display-manager-start[1651]: Fatal server error:
machine# [ 22.127069] display-manager-start[1651]: (EE) no screens found(EE) 
```
