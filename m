From: "garrett-hopper" <garrett-hopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patch systemd-nspawn to check /etc/localtime against /etc/zoneinfo instead of /usr/share/zoneinfo
Date: Mon, 25 May 2020 16:04:50 +0000
Message-ID: <88852.c633635908@nixpkgs.nixlore.dev>
In-Reply-To: <88852@nixpkgs.nixlore.dev>
References: <88852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88852#issuecomment-633635908
X-GitHub-Login: garrett-hopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, that's strange.

Is your `localtime` file somehow pointing to `/usr/share/zoneinfo`?
`ls -l /etc/localtime`: `/etc/localtime -> /etc/zoneinfo/America/Chicago`.

I'm running the latest Archlinux bootstrap archive.
https://www.archlinux.org/download
https://mirrors.acm.wpi.edu/archlinux/iso/2020.05.01/archlinux-bootstrap-2020.05.01-x86_64.tar.gz

I unarchive this file and then run `sudo systemd-nspawn -D root.x86_64` (`root.x86_64` is the root folder of the bootstrap image.)

```
> sudo systemd-nspawn -D root.x86_64
Spawning container root.x8664 on /$path/root.x86_64.
Press ^] three times within 1s to kill container.
/etc/localtime does not point into /usr/share/zoneinfo/, not updating container timezone.
[root@root ~]#
```

I'm running NixOS with the `https://nixos.org/channels/nixos-20.03` channel and `systemctl --version` gives me `systemd 243`.

My timezone is configured via the `time.timeZone` NixOS configuration property.
