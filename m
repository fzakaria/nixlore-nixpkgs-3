From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-udev-settle.service is overused
Date: Wed, 24 Aug 2022 20:03:51 +0000
Message-ID: <73095.c1226217455@nixpkgs.nixlore.dev>
In-Reply-To: <73095@nixpkgs.nixlore.dev>
References: <73095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73095#issuecomment-1226217455
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any way to reduce the amount of time it waits? I'm root on ZFS (which is very nice otherwise, but otherwise makes this check futile, since the pools are obviously already mounted at that point or it wouldn't be booting) and it adds 7 seconds to my boot time, and is currently also the most time-consuming thing in my boot:
```
❯ systemd-analyze blame
7.101s systemd-udev-settle.service
```
Attempting to mask it in my configuration results in this, probably due to the zfs dependency:
```
Failed to start zfs-import.target: Unit systemd-udev-settle.service is masked.
warning: error(s) occurred while switching to the new configuration
```
I will ping the other ticket on openzfs as well
