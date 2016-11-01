From: "KibaFox" <KibaFox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bumblebee gives an error on ThinkPad - DRM interface version 1.4: Permission denied
Date: Tue, 01 Nov 2016 23:26:55 +0000
Message-ID: <20009.c257729505@nixpkgs.nixlore.dev>
In-Reply-To: <20009@nixpkgs.nixlore.dev>
References: <20009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20009#issuecomment-257729505
X-GitHub-Login: KibaFox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to verify that the hardware is working.  I disabled all the Bumblebee configuration and added the following to my NixOS configuration:

```
services.xserver.videoDrivers = [ "nvidia" ];
```

After a `nixos-rebuild switch` and a reboot, X would not start, so I went into my BIOS and changed my display settings from Optimus to Discrete.  After that, X was able to start.  I connected a monitor to the display port and used `xrandr` to get my display working on the extra monitor.

So, it doesn't look like a hardware issue.  I'd prefer not to have to keep my laptop in Discrete settings and keep my Nvidia graphics card on all the time, this uses extra battery power and makes my machine hot.

My goal is to be able to attach an external monitor to my laptop, which requires using the Nvidia graphics card.  I'd also like my laptop to be portable and I'd prefer to not have to keep switching it back between Discrete and Integrated manually (especially since I'll have to change my NixOS configuration too).  Optimus could prevent me from having to do that, but this Bumblebee issue has me stumped.
