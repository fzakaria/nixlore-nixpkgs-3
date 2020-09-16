From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch seems to hang (waiting for a password?)
Date: Wed, 16 Sep 2020 16:24:26 +0000
Message-ID: <23323.c693516856@nixpkgs.nixlore.dev>
In-Reply-To: <23323@nixpkgs.nixlore.dev>
References: <23323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23323#issuecomment-693516856
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To cancel the waiting task, you can use STRG + C. You might get a hint what it was.

I have this problem with 20.09alpha31.d351e49b641 (Nightingale), so it's not solved.

```
...
restarting the following units: network-addresses-enp4s0.service, sshd.service, systemd-journald.service
^Cstarting the following units: audit.service, cpufreq.service, fail2ban.service, kmod-static-nodes.service, netdata.service, network-local-commands.service, network-setup.service, nscd.service, postfix.service, rngd.service, smartd.service, systemd-modules-load.service, systemd-resolved.service, systemd-sysctl.service, systemd-timesyncd.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, vnstat.service
Failed to start fail2ban.service: Unit fail2ban.service has a bad unit file setting.
See system logs and 'systemctl status fail2ban.service' for details.
Job for systemd-resolved.service failed because a timeout was exceeded.
See "systemctl status systemd-resolved.service" and "journalctl -xe" for details.
```

It wants to restart fail2ban, even tho the configuration is `services.fail2ban.enable = false;`.
Also systemd-resolved does not start.

`warning: error(s) occurred while switching to the new configuration`

We might want to add a general timeout, so it don't waits forever.
