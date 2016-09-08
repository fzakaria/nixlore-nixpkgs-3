From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus: unable to reload configuration: Failed to open "/etc/dbus-1/system.conf"
Date: Thu, 08 Sep 2016 15:05:07 +0000
Message-ID: <16514.c245628286@nixpkgs.nixlore.dev>
In-Reply-To: <16514@nixpkgs.nixlore.dev>
References: <16514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16514#issuecomment-245628286
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've figured out the `listen` problem.

I'm using FHS paths here to hopefully make it clearer.

`dbus-daemon --system` will make the daemon read `/usr/share/dbus-1/system.conf` which has a line to include `/etc/dbus-1/system-local.conf` for overriding settings, so `-local.conf` only has the overridden config.

If you create `/etc/dbus-1/system.conf` that will **replace** `/usr/share/dbus-1/system.conf`, so if we move `-local` to `system.conf` that will only contain a subset of settings and thus fail.

I think I know how to fix this. I'll get back shortly.
