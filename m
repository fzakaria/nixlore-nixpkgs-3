From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bidirectional container access
Date: Wed, 06 Jul 2016 16:14:08 +0000
Message-ID: <16754.c230823073@nixpkgs.nixlore.dev>
In-Reply-To: <16754@nixpkgs.nixlore.dev>
References: <16754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16754#issuecomment-230823073
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case you talk about host, yes, it "has mymachines in it, and that nscd is running."
As for containers, yes, too:

```
$ sudo nixos-container run d-live -- cat /etc/nsswitch.conf | grep myma
hosts:     files  dns   myhostname mymachines

$ sudo nixos-container run d-live -- systemctl status nscd
● nscd.service - Name Service Cache Daemon
   Loaded: loaded (/nix/store/kq1cjmi618g4rc8nniknjk21z05hlcdv-unit-nscd.service/nscd.service; bad; vendor preset: enabled)
   Active: active (running) since Wed 2016-07-06 12:58:21 UTC; 3h 14min ago
 Main PID: 238 (nscd)
   CGroup: /system.slice/system-container.slice/container@d-live.service/system.slice/nscd.service
           └─238 nscd -f /nix/store/jy3ghxvh67r4f7cz5x0rwrda91dsyrk7-nscd.conf

Jul 06 12:58:21 d-live nscd[238]: 238 monitoring directory `/etc` (2)
Jul 06 12:58:21 d-live nscd[238]: 238 monitoring file `/etc/resolv.conf` (5)
Jul 06 12:58:21 d-live nscd[238]: 238 monitoring directory `/etc` (2)
Jul 06 15:25:17 d-live nscd[238]: 238 monitored file `/etc/hosts` was moved into place, adding watch
Jul 06 15:25:17 d-live nscd[238]: 238 monitored file `/etc/group` was moved into place, adding watch
Jul 06 15:25:17 d-live nscd[238]: 238 monitoring file `/etc/group` (7)
Jul 06 15:25:17 d-live nscd[238]: 238 monitoring directory `/etc` (2)
Jul 06 15:25:17 d-live nscd[238]: 238 monitored file `/etc/passwd` was moved into place, adding watch
Jul 06 15:25:17 d-live nscd[238]: 238 monitoring file `/etc/passwd` (8)
Jul 06 15:25:17 d-live nscd[238]: 238 monitoring directory `/etc` (2)

$ sudo nixos-container run d-live -- cat /etc/hosts
127.0.0.1 localhost

192.168.102.1 iron
192.168.102.1 iron_local
192.168.102.2 d-live
```

The hosts in /etc/hosts are manually added.
