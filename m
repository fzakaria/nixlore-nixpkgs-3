From: "jcbrand" <jcbrand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xserver inside a systemd container (Cannot open virtual console 7 (No such file or directory))
Date: Tue, 21 Feb 2017 13:57:20 +0000
Message-ID: <23043.c281350924@nixpkgs.nixlore.dev>
In-Reply-To: <23043@nixpkgs.nixlore.dev>
References: <23043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23043#issuecomment-281350924
X-GitHub-Login: jcbrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On IRC @cillianderoiste pointed out that this issue might be related to the `allowedDevices` option and the fact that now systemd's DevicePolicy` is set to "closed" which is the reason `/dev/net/tun` could not be created inside containers.

See here:
* https://github.com/NixOS/nixpkgs/issues/18708
* https://github.com/NixOS/nixpkgs/pull/19523/commits/3ee25d42c7f705dcdeb01a3dc40c3452b18896b0

And info on DevicePolicy: https://www.freedesktop.org/software/systemd/man/systemd.resource-control.html#DevicePolicy=

I've set containers.foo.allowedDevices to allow "/dev/console" and "/dev/tty0" but it doesn't seem to make a difference.
