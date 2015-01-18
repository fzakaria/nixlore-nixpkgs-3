From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enables /etc/rc.local compatibility via systemd
Date: Sun, 18 Jan 2015 19:24:37 +0000
Message-ID: <5825.c70421541@nixpkgs.nixlore.dev>
In-Reply-To: <5825@nixpkgs.nixlore.dev>
References: <5825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5825#issuecomment-70421541
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I just did reboot my server and everything is working totally fine

```
[root@mail:~]# systemctl status rc-local.service
● rc-local.service - Execute /etc/rc.local
   Loaded: loaded (/nix/store/hash-unit-rc-local.service/rc-local.service)
   Active: active (exited) since Sun 2015-01-18 20:21:04 CET; 20s ago
  Process: 1275 ExecStart=/etc/rc.local (code=exited, status=0/SUCCESS)
 Main PID: 1275 (code=exited, status=0/SUCCESS)
   CGroup: /system.slice/rc-local.service
           ├─1289 /run/current-system/sw/bin/opendkim -x /etc/opendkim.conf -u opendkim -P /var/run/opendkim/opendkim.pid -l
           └─1290 /run/current-system/sw/bin/opendkim -x /etc/opendkim.conf -u opendkim -P /var/run/opendkim/opendkim.pid -l

Jan 18 20:21:04 mail systemd[1]: Started Execute /etc/rc.local.

[root@mail:~]# cat /sys/block/sda/queue/scheduler
noop cfq [deadline] 

[root@mail:~]# uptime 
 20:21pm  up   0:00,  1 user,  load average: 0.40, 0.11, 0.04

```

`After=network.target` I took from https://lists.debian.org/debian-user/2014/08/msg01366.html
