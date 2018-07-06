From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Giving the loopback network interface an alias IP in configuration.nix seems tricky
Date: Fri, 06 Jul 2018 18:52:38 +0000
Message-ID: <7227.c403118286@nixpkgs.nixlore.dev>
In-Reply-To: <7227@nixpkgs.nixlore.dev>
References: <7227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7227#issuecomment-403118286
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the same:

```
$ systemctl list-jobs
   JOB UNIT                                TYPE  STATE  
734400 network-interfaces.target           start waiting
734450 sys-subsystem-net-devices-lo.device start running
734449 network-link-lo.service             start waiting

3 jobs listed.

Jul 06 18:36:04 zoidberg systemd[1]: sys-subsystem-net-devices-lo.device: Job sys-subsystem-net-devices-lo.device/star>
Jul 06 18:38:07 zoidberg systemd[1]: sys-subsystem-net-devices-lo.device: Job sys-subsystem-net-devices-lo.device/star>
Jul 06 18:38:07 zoidberg systemd[1]: Timed out waiting for device sys-subsystem-net-devices-lo.device.
Jul 06 18:38:07 zoidberg systemd[1]: sys-subsystem-net-devices-lo.device: Job sys-subsystem-net-devices-lo.device/star>
Jul 06 18:40:09 zoidberg systemd[1]: sys-subsystem-net-devices-lo.device: Job sys-subsystem-net-devices-lo.device/star>
Jul 06 18:40:09 zoidberg systemd[1]: Timed out waiting for device sys-subsystem-net-devices-lo.device.
Jul 06 18:40:09 zoidberg systemd[1]: sys-subsystem-net-devices-lo.device: Job sys-subsystem-net-devices-lo.device/star>
Jul 06 18:50:18 zoidberg systemd[1]: sys-subsystem-net-devices-lo.device: Job sys-subsystem-net-devices-lo.device/star>
Jul 06 18:50:18 zoidberg systemd[1]: Timed out waiting for device sys-subsystem-net-devices-lo.device.
Jul 06 18:50:18 zoidberg systemd[1]: sys-subsystem-net-devices-lo.device: Job sys-subsystem-net-devices-lo.device/star>
```
