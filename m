From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: timesyncd on 16.03
Date: Tue, 12 Jul 2016 21:34:35 +0000
Message-ID: <16894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16894
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
timedatectl status 
Failed to query server: Connection timed out
```

There are multiple things wrong here; it doesn't show to _which_ server it tries to connect, it doesn't say how long it tried to connect (i.e., what the timeout value is). Probably all upstream problems. 

The only relevant configuration is:

```
services.timesyncd.enable = true;
```

systemd-timesyncd is running according to a process listing. 

journalctl shows

`systemd-timedated: /etc/localtime should be a symbolic link to a time zone data file in /usr/share/zoneinfo/`

This seems to indicate that the timesyncd module is not written correctly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16894
