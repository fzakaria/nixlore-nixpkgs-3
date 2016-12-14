From: "areina" <areina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntpd.service does not shut down cleanly
Date: Wed, 14 Dec 2016 12:32:44 +0000
Message-ID: <21136.c267022573@nixpkgs.nixlore.dev>
In-Reply-To: <21136@nixpkgs.nixlore.dev>
References: <21136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21136#issuecomment-267022573
X-GitHub-Login: areina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
same issue here, but when I boot, ntpd is already as defunct. I attach some info and I hope this could be useful for you:
```
$ ps aux | grep ntp
ntp        894  0.0  0.0      0     0 ?        Zsl  13:26   0:00 [ntpd] <defunct>
```
strace at that moment:
```
strace -f -s99999 -v -p 894
strace: Process 894 attached
futex(0x55ae0f586508, FUTEX_WAIT_BITSET_PRIVATE|FUTEX_CLOCK_REALTIME, 0, NULL, ffffffff
```
strace while systemctl stop ntpd.service is executed:
```
) = ? ERESTARTSYS (To be restarted if SA_RESTART is set)
futex(0x55ae0f586508, FUTEX_WAIT_BITSET_PRIVATE|FUTEX_CLOCK_REALTIME, 0, NULL, ffffffff <unfinished ...>
```
and strace when the process is finally killed:
```
+++ killed by SIGKILL +++
```
