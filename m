From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-tmpfiles /tmp cleanup surprises applications and cannot easily be overridden
Date: Mon, 04 May 2020 20:53:33 +0000
Message-ID: <86600.c623699735@nixpkgs.nixlore.dev>
In-Reply-To: <86600@nixpkgs.nixlore.dev>
References: <86600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86600#issuecomment-623699735
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's quite some distros (RHEL, CentOS, Ubuntu, …) that also [remove contents in `/tmp` regularily](https://serverfault.com/questions/377348/when-does-tmp-get-cleared/377349), not just on boot, so I wouldn't consider occasional cleaning up of `/tmp` that unusual.

I don't think that is the case.

On my Ubuntu 18.04, `/tmp` does not have an `age` column set, so it should not get cleared at all (at least not by `systemd-tmpfiles`):

```
% grep ' /tmp ' /usr/lib/tmpfiles.d/tmp.conf
D /tmp 1777 root root -
```

Same for 20.04.

All of the Debian family distros change it from the default, because debian upstream does it:

https://sources.debian.org/patches/systemd/241-7%7Edeb10u4/debian/Bring-tmpfiles.d-tmp.conf-in-line-with-Debian-defaul.patch/
