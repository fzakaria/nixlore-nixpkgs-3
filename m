From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DisplayLink driver and module
Date: Thu, 01 Sep 2016 01:55:21 +0000
Message-ID: <18041.c243954616@nixpkgs.nixlore.dev>
In-Reply-To: <18041@nixpkgs.nixlore.dev>
References: <18041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18041#issuecomment-243954616
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized in my last attempt I wasn't running `DisplayLinkManager` as root, so that accounts for some of the failure -_-

It does seem to require the `/var/log/displaylink` directory to pre-exist. If I create the directory first and then run `DisplayLinkManager`, I end up with this:

```
chris@renzo /v/l/displaylink> ll
total 84K
-rw-r--r-- 1 root root 3.5K Aug 31 21:37 DisplayLinkManager.log
-rw-r--r-- 1 root root  76K Aug 31 21:37 FirmwareTrace.log
-rw-r--r-- 1 root root  256 Aug 31 21:37 'LG TV_GSM0001-2013.1.01010101.edid'
```

Both log files are encrypted, but the good news is it seems to have at least detected the display (I do indeed have an LG television connected). Output from `xrandr` commands is unchanged, however.

Full strace: [gist](https://gist.github.com/chris-martin/218482741a1ad9c4358a6d25a1d138e9). All of that output is from before the displaylink adapter is connected. There is no further strace output produced when it is connected or disconnected.
