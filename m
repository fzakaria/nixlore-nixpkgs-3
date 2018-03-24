From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fullscreen opengl does not work, leads to hang
Date: Sat, 24 Mar 2018 15:43:27 +0000
Message-ID: <37673.c375899558@nixpkgs.nixlore.dev>
In-Reply-To: <37673@nixpkgs.nixlore.dev>
References: <37673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37673#issuecomment-375899558
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I solved this! I tried everything, but then I was reading "journalctl", I noticed that Xorg complains that it can't find "ati" and "vesa" - although it then starts "radeon" normally.

I thought that "ati" was actually driver for old amd cards, so I was surprised that it is actually part of Xorg DDE driver (xf86-ati). So, when I added "ati" and "vesa":
```
services.xserver.videoDrivers = [ "radeon" "ati" "vesa" ];
```
after reboot the problem is gone!
