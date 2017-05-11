From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearch service: remove postStart script
Date: Thu, 11 May 2017 12:42:19 +0000
Message-ID: <25701.c300777010@nixpkgs.nixlore.dev>
In-Reply-To: <25701@nixpkgs.nixlore.dev>
References: <25701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25701#issuecomment-300777010
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran the logstash test. It loops until it gets the expected result.

```
one# [    4.978303] systemd[1]: Started Name Service Cache Daemon.
one# [    4.989546] nscd[843]: 843 monitoring directory `/etc` (2)
one# [    4.991902] systemd[1]: Startup finished in 2.499s (kernel) + 2.460s (userspace) = 4.959s.
one# [    4.997228] nscd[843]: 843 monitoring file `/etc/hosts` (4)
one# [    4.998320] nscd[843]: 843 monitoring directory `/etc` (2)
one# [    5.003438] nscd[843]: 843 monitoring file `/etc/resolv.conf` (5)
one# [    5.005775] nscd[843]: 843 monitoring directory `/etc` (2)
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one# [    5.728642] dhcpcd[839]: eth0: Router Advertisement from fe80::2
one# [    5.731380] dhcpcd[839]: eth0: adding address fec0::5054:ff:fe12:3456/64
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one# [   26.306764] logstash[535]: {:timestamp=>"2017-05-11T12:40:57.406000+0000", :message=>"Pipeline main started"}
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 1
one# [   26.991390] logstash[535]: Could not load : can't convert nil into String
one# [   26.999073] logstash[535]: {
one# [   26.999841] logstash[535]:        "message" => "flowers\n",
one# [   27.000762] logstash[535]:       "@version" => "1",
one# [   27.001582] logstash[535]:     "@timestamp" => "2017-05-11T12:40:57.236Z",
one# [   27.003423] logstash[535]:           "type" => "test",
one# [   27.005248] logstash[535]:           "host" => "one",
one# [   27.007100] logstash[535]:        "command" => "echo flowers"
one# [   27.007985] logstash[535]: }
one# [   27.749304] logstash[535]: Could not load : can't convert nil into String
one# [   27.759496] logstash[535]: {
one# [   27.760202] logstash[535]:        "message" => "flowers\n",
one# [   27.760862] logstash[535]:       "@version" => "1",
one# [   27.761511] logstash[535]:     "@timestamp" => "2017-05-11T12:40:58.185Z",
one# [   27.762240] logstash[535]:           "type" => "test",
one# [   27.762841] logstash[535]:           "host" => "one",
one# [   27.764547] logstash[535]:        "command" => "echo flowers"
one# [   27.766296] logstash[535]: }
one: running command: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep flowers
one: exit status 0
one: must fail: journalctl -n 20 _SYSTEMD_UNIT=logstash.service | grep dragons
one: exit status 1
collecting coverage data
one: running command: test -e /sys/kernel/debug/gcov
one: exit status 1
syncing
one: running command: sync
one: exit status 0
test script finished in 28.90s
cleaning up
killing one (pid 28073)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-logstash.drv-0/vde1.ctl': Directory not empty
/nix/store/57yl01ax9wl6g9j2vp0p8xbznv0p6bqs-vm-test-run-logstash

```
