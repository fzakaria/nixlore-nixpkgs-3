From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shutdown hangs forever
Date: Sat, 31 May 2014 09:28:54 +0000
Message-ID: <2780.c44743656@nixpkgs.nixlore.dev>
In-Reply-To: <2780@nixpkgs.nixlore.dev>
References: <2780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2780#issuecomment-44743656
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I checked out the watchdog thing. The docs are here: http://www.freedesktop.org/software/systemd/man/systemd-system.conf.html#RuntimeWatchdogSec=

Like you said, it only works if the watchdog hardware is available.

However I'm running it inside Virtualbox. It appears that VirtualBox does have a watchdog functionality http://www.virtualbox.org/manual/ch09.html#vboxwatchdog

However I'm lost as to how I would be able to set this all up. Would prefer the timeout to be closer to 1 minute or 30 seconds.

There doesn't seem to be a nix expression for changing the value either. Unless you're referring to this? http://nixos.org/nixos/manual/#opt-systemd.extraConfig
