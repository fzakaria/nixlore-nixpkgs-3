From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-journal-gatewayd: add systemd-journal group
Date: Sun, 28 Dec 2014 20:25:39 +0000
Message-ID: <5486.c68218316@nixpkgs.nixlore.dev>
In-Reply-To: <5486@nixpkgs.nixlore.dev>
References: <5486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5486#issuecomment-68218316
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, you make a good point, we just need to find some other solution, this issue blocks making of the service and package for Panamax that I am doing.

I will change this pull request and add a proper commit, I just need to know first, what the hell are other things inside `tmpfiles.d/systemd.conf` and do we need all of that? probably not.
here is the current content of `tmpfiles.d/systemd.conf` file:

```
#  This file is part of systemd.
#
#  systemd is free software; you can redistribute it and/or modify it
#  under the terms of the GNU Lesser General Public License as published by
#  the Free Software Foundation; either version 2.1 of the License, or
#  (at your option) any later version.

# See tmpfiles.d(5) for details

d /run/user 0755 root root -
F! /run/utmp 0664 root utmp -

d /run/systemd/ask-password 0755 root root -
d /run/systemd/seats 0755 root root -
d /run/systemd/sessions 0755 root root -
d /run/systemd/users 0755 root root -
d /run/systemd/machines 0755 root root -
d /run/systemd/shutdown 0755 root root -
d /run/systemd/netif 0755 systemd-network systemd-network -
d /run/systemd/netif/links 0755 systemd-network systemd-network -
d /run/systemd/netif/leases 0755 systemd-network systemd-network -

d /run/log 0755 root root -

z /run/log/journal 2755 root systemd-journal - -
Z /run/log/journal/%m ~2750 root systemd-journal - -

z /var/log/journal 2755 root systemd-journal - -
z /var/log/journal/%m 2755 root systemd-journal - -

d /var/lib/systemd 0755 root root -
d /var/lib/systemd/coredump 0755 root root 3d
```

I could add these lines:

```
z /run/log/journal 2755 root systemd-journal - -
Z /run/log/journal/%m ~2750 root systemd-journal - -

z /var/log/journal 2755 root systemd-journal - -
z /var/log/journal/%m 2755 root systemd-journal - -
```

to `tmpfiles.d/nixos.conf` right [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix#L1031), but I would like a second opinion for that.

cc maintainers of systemd: @edolstra and @peti
