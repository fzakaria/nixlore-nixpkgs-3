From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03: ntpd fails to shutdown properly
Date: Mon, 09 Apr 2018 21:21:09 +0000
Message-ID: <38627.c379897851@nixpkgs.nixlore.dev>
In-Reply-To: <38627@nixpkgs.nixlore.dev>
References: <38627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38627#issuecomment-379897851
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
root@link> ps aux | grep ntp
ntp        1992  0.0  0.0      0     0 ?        Zsl  Apr08   0:00 [ntpd] <defunct>
root       8590  0.0  0.0 120768  2272 pts/1    S+   16:18   0:00 grep ntp
```
1992 is defunct, and
```
root@link> systemctl status ntpd
● ntpd.service - NTP Daemon
   Loaded: loaded (/nix/store/ask7jccdhxxpn4h803jj2v0xgyrh2dmg-unit-ntpd.service/ntpd.service; enabled; vendor preset: enabled)
   Active: active (running) since Sun 2018-04-08 01:05:30 CDT; 1 day 15h ago
 Main PID: 1992 (ntpd)
    Tasks: 2 (limit: 19660)
   CGroup: /system.slice/ntpd.service
           ├─1992 [ntpd]
           └─1994 ntpd -g -c /nix/store/5rqijsgj8fgc7q1irxa25hk5jf07562k-ntp.conf -u ntp:nogroup
```
Shot in the dark: I'm guessing `ntpd` dies or something and is restarted, or perhaps it incorrectly `wait`s on a child or something. systemd then loses track of the main PID, and upon timeout just kills the whole cgroup or something.
