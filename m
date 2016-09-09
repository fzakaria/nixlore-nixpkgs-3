From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caps lock indicator light does not work during stage 1 boot
Date: Fri, 09 Sep 2016 05:03:41 +0000
Message-ID: <12456.c245820232@nixpkgs.nixlore.dev>
In-Reply-To: <12456@nixpkgs.nixlore.dev>
References: <12456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12456#issuecomment-245820232
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) still an issue?

Also, there is workaround proposed in the debian bug:

> Samuel Thibault, le Thu 11 Jun 2015 16:28:03 +0200, a écrit :
> 
> > Samuel Thibault, le Thu 11 Jun 2015 10:08:09 +0200, a écrit :
> > 
> > > Putting
> > > 
> > > `SUBSYSTEM=="leds", ENV{DEVPATH}=="*/input*::capslock", ATTR{trigger}="kbd-ctrlllock"`
> > > 
> > > in /etc/udev/rules.d/50-leds.rules seems to be doing the work.
> > 
> > Except that it makes my system unbootable. For whatever reason, systemd
> > indefinitely waits for the network to become available...
> 
> `ACTION=="add", SUBSYSTEM=="leds", ENV{DEVPATH}=="*/input*::capslock", ATTR{trigger}="kbd-ctrlllock"`
> 
> works, however :)
> 
> Samuel

Has anyone tested it?
