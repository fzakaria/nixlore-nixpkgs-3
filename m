From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus service: use /etc/dbus-1 for configuration
Date: Wed, 01 Feb 2017 14:11:56 +0000
Message-ID: <22343.c276666495@nixpkgs.nixlore.dev>
In-Reply-To: <22343@nixpkgs.nixlore.dev>
References: <22343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22343#issuecomment-276666495
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A disadvantage of the older approach is that those who do start dbus-daemon by themselves (like Xfce) will anyway go through `$out/share/dbus-1/system.conf`, which then includes nearly the same file. This also requires hacks like copying and `sed`ding them, and overriding upstream units. For example, they originally also have a call to reload something in dbus which we have removed by our overrides. Feels fishy to me.

We can be sure that dbus will read its own configuration file, and they definitely won't remove inclusion of `/etc/dbus-1/*-local.conf` files any time soon (feels like a major breakage to me, for example they still include `/etc/dbus-1/local.conf` even though they mark it as deprecated). I imagine that other distributions/users rely on this file and it's somewhat standartized.

I don't think explicit config file helps users to understand what's going on much because: `/etc/dbus-1/*-local.conf` are seemingly well-known files and their `local` suffixes hint clearly that they are our overrides, not complete upstream config; the config itself resides in the package directory, which is a usual situation for NixOS. Finally, closer to the upstream feels better to me -- both in maintenance and in users' expectations (there are more users familiar with upstream than there are with NixOS).

Your concern about `system.d` and `/run/current-system/sw/share` in general goes away if we remove our change of datadir to `/run/current-system/sw/share` -- then D-Bus will read its configuration files from `$out` which seems the best way to me.
