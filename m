From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.pystemd: 0.5.0 -> 0.6.0
Date: Thu, 02 May 2019 09:18:36 +0000
Message-ID: <60735.c488606328@nixpkgs.nixlore.dev>
In-Reply-To: <60735@nixpkgs.nixlore.dev>
References: <60735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60735#issuecomment-488606328
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes:

```
Improve in-repo docs.
changed license from BSD to LGPL-2.1+.
Raise DBusInterruptedError instead of DBusBaseError when a system call is interrupted.
expose sd_bus_match_signal as Dbus.match_signal for easy monitoring of the bus.
Drop python 2 support and six requirement.
Auto convert Path object to bytes so that can be passed to dbus.
Add service_type to pystemd.run for easy Type selection.
Many new DBus properties.
access interface methods and properties directly.
systemd1.Manager.StartTransientUnit now support extra units, allowing users to also create timer/path transient units.
pystemd.run now waits for start unit job to finish, before even thinking in tearing down the unit (and closing pty's)
```

This dropped python 2 support and changed license, will update accordingly.
