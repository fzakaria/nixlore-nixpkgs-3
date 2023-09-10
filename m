From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdmonitor service in 19.09 is misconfigured and fails to start
Date: Sun, 10 Sep 2023 10:22:51 +0000
Message-ID: <72394.c1712775338@nixpkgs.nixlore.dev>
In-Reply-To: <72394@nixpkgs.nixlore.dev>
References: <72394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72394#issuecomment-1712775338
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I went through this again. The challenge here is that mdadm provides a very elaborate set of udev rules that interact with a small fleet of systemd timers and services that are hard to decipher.

Deactivating the monitor service isn't really easily possible as the udev rules trigger this and we'd have to change those based on system config instead of package config ... 

I'm not even sure all the elaborate things the udev rules and services do actually do what they are supposed to do, however, that makes it an even stronger case to at least get the monitoring and notifications right.

Note: from a perspective of our Flying Circus platform, we monitor `/proc/mdstat` using regular check utilities and do not rely on those. However, on my personal machine I'd rather see an email from the mdadm monitor... I'm also not quite sure whether rebuilds/hot spare activation happen properly if the monitor isn't there ... (I would hope that those low level activities are done in the kernel module and don't rely on userland ..., however looking at the reshape services, I'm not quite sure.)

So. New plan: 

* [x] clean up the mdadm contents between users using `environment.etc."mdadm.conf"` and the explicit config  and how it gets passed around initrd and the final system.
* [x] provide a warning to allow new users to orient themselves quickly, but don't break the build to avoid harassing existing users that fixed this in their mdadm conf directly. 
* [x] add test coverage to demonstrate at least that the monitor now runs and the config file looks clean
