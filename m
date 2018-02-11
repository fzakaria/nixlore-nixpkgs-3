From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Giving the loopback network interface an alias IP in configuration.nix seems tricky
Date: Sun, 11 Feb 2018 21:56:07 +0000
Message-ID: <7227.c364792821@nixpkgs.nixlore.dev>
In-Reply-To: <7227@nixpkgs.nixlore.dev>
References: <7227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7227#issuecomment-364792821
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally had a chance to follow up on this. Using the config that @Mic92 suggested above, I still get these errors:

```
-- Logs begin at Sun 2018-01-21 22:04:12 UTC. --
Feb 11 21:46:03 vpn-sjc-v systemd[1]: sys-subsystem-net-devices-lo.device: Job sys-subsystem-net-devices-lo.device/start timed out.
Feb 11 21:46:03 vpn-sjc-v systemd[1]: Timed out waiting for device sys-subsystem-net-devices-lo.device.
-- Subject: Unit sys-subsystem-net-devices-lo.device has failed
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit sys-subsystem-net-devices-lo.device has failed.
-- 
-- The result is timeout.
Feb 11 21:46:03 vpn-sjc-v systemd[1]: sys-subsystem-net-devices-lo.device: Job sys-subsystem-net-devices-lo.device/start failed with result 'timeout'.
-- Reboot --
Feb 11 21:48:29 vpn-sjc-v systemd[1]: sys-subsystem-net-devices-lo.device: Job sys-subsystem-net-devices-lo.device/start timed out.
Feb 11 21:48:29 vpn-sjc-v systemd[1]: Timed out waiting for device sys-subsystem-net-devices-lo.device.
-- Subject: Unit sys-subsystem-net-devices-lo.device has failed
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit sys-subsystem-net-devices-lo.device has failed.
-- 
-- The result is timeout.
Feb 11 21:48:29 vpn-sjc-v systemd[1]: sys-subsystem-net-devices-lo.device: Job sys-subsystem-net-devices-lo.device/start failed with result 'timeout'.
Feb 11 21:51:01 vpn-sjc-v systemd[1]: sys-subsystem-net-devices-lo.device: Job sys-subsystem-net-devices-lo.device/start timed out.
Feb 11 21:51:01 vpn-sjc-v systemd[1]: Timed out waiting for device sys-subsystem-net-devices-lo.device.
-- Subject: Unit sys-subsystem-net-devices-lo.device has failed
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit sys-subsystem-net-devices-lo.device has failed.
-- 
-- The result is timeout.
Feb 11 21:51:01 vpn-sjc-v systemd[1]: sys-subsystem-net-devices-lo.device: Job sys-subsystem-net-devices-lo.device/start failed with result 'timeout'.

```

`lo` *does* actually get the `10.8.8.8` address. However, boot-up and NixOps `deploy` takes a lot longer, presumably because of the timeouts. So something is still not quite right here.
