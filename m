From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 19.09 upgrade may change network interface naming
Date: Sun, 13 Oct 2019 16:18:44 +0000
Message-ID: <71086.c541432635@nixpkgs.nixlore.dev>
In-Reply-To: <71086@nixpkgs.nixlore.dev>
References: <71086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71086#issuecomment-541432635
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my particular case, the name for an Intel Ethernet controller changed from `enp1s0` to `eno0`:
before upgrade:
```
[...]
Aug 29 19:02:46 kernel: e1000e: Intel(R) PRO/1000 Network Driver - 3.2.6-k
Aug 29 19:02:46 kernel: e1000e: Copyright(c) 1999 - 2015 Intel Corporation.
Aug 29 19:02:46 kernel: e1000e 0000:01:00.0: Interrupt Throttling Rate (ints/sec) set to dynamic conservative mode
Aug 29 19:02:46 kernel: e1000e 0000:01:00.0 0000:01:00.0 (uninitialized): registered PHC clock
Aug 29 19:02:46 kernel: e1000e 0000:01:00.0 eth0: (PCI Express:2.5GT/s:Width x1) 00:22:4d:87:b0:ff
Aug 29 19:02:46 kernel: e1000e 0000:01:00.0 eth0: Intel(R) PRO/1000 Network Connection
Aug 29 19:02:46 kernel: e1000e 0000:01:00.0 eth0: MAC: 3, PHY: 8, PBA No: FFFFFF-0FF
[...]
Aug 29 19:02:46 kernel: e1000e 0000:01:00.0 enp1s0: renamed from eth0
[...]
```
journal output after the upgrade:
```
[...]
Oct 13 14:42:08 kernel: e1000e: Intel(R) PRO/1000 Network Driver - 3.2.6-k
Oct 13 14:42:08 kernel: e1000e: Copyright(c) 1999 - 2015 Intel Corporation.
Oct 13 14:42:08 kernel: e1000e 0000:01:00.0: Interrupt Throttling Rate (ints/sec) set to dynamic conservative mode
Oct 13 14:42:08 kernel: e1000e 0000:01:00.0 0000:01:00.0 (uninitialized): registered PHC clock
Oct 13 14:42:09 kernel: e1000e 0000:01:00.0 eth0: (PCI Express:2.5GT/s:Width x1) 00:22:4d:87:b0:ff
Oct 13 14:42:09 kernel: e1000e 0000:01:00.0 eth0: Intel(R) PRO/1000 Network Connection
Oct 13 14:42:09 kernel: e1000e 0000:01:00.0 eth0: MAC: 3, PHY: 8, PBA No: FFFFFF-0FF
[...]
Oct 13 14:42:09 systemd-udevd[409]: Using default interface naming scheme 'v243'.
[...]
Oct 13 14:42:09 kernel: e1000e 0000:01:00.0 eno0: renamed from eth0
Oct 13 14:42:09 systemd-udevd[409]: eth0: Process '/nix/store/ily14d68xl11cnbbkf9svwnzwsrrnzah-bash-4.4-p23/bin/sh -c 'echo 2 > /proc/sys/net/ipv6/conf/eth0/use_tempaddr'' failed with exit code 1.
[...]
```
Kernel version was 4.19.79 in both cases.
