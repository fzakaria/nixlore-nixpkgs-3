From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Giving the loopback network interface an alias IP in configuration.nix seems tricky
Date: Sat, 21 Oct 2017 01:26:19 +0000
Message-ID: <7227.c338354698@nixpkgs.nixlore.dev>
In-Reply-To: <7227@nixpkgs.nixlore.dev>
References: <7227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7227#issuecomment-338354698
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, is this actually resolved? I try this in my config:

```
networking.interfaces."lo:unbound".ip4 = [
  { address = "10.8.8.8"; prefixLength = 32; }
];
```

And I get this:

```
Oct 21 01:07:04 host systemd[1]: sys-subsystem-net-devices-lo:unbound.device: Job sys-subsystem-net-devices-lo:unbound.device/start timed out.
Oct 21 01:07:04 host systemd[1]: Timed out waiting for device sys-subsystem-net-devices-lo:unbound.device.
-- Subject: Unit sys-subsystem-net-devices-lo:unbound.device has failed
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit sys-subsystem-net-devices-lo:unbound.device has failed.
-- 
-- The result is timeout.
Oct 21 01:07:04 host systemd[1]: sys-subsystem-net-devices-lo:unbound.device: Job sys-subsystem-net-devices-lo:unbound.device/start failed with result 'timeout
Oct 21 01:09:52 host systemd[1]: sys-subsystem-net-devices-lo:unbound.device: Job sys-subsystem-net-devices-lo:unbound.device/start timed out.
Oct 21 01:09:52 host systemd[1]: Timed out waiting for device sys-subsystem-net-devices-lo:unbound.device.
-- Subject: Unit sys-subsystem-net-devices-lo:unbound.device has failed
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit sys-subsystem-net-devices-lo:unbound.device has failed.
-- 
-- The result is timeout.
Oct 21 01:09:52 host systemd[1]: sys-subsystem-net-devices-lo:unbound.device: Job sys-subsystem-net-devices-lo:unbound.device/start failed with result 'timeout
-- Reboot --
Oct 21 01:17:18 host systemd[1]: sys-subsystem-net-devices-lo:unbound.device: Job sys-subsystem-net-devices-lo:unbound.device/start timed out.
Oct 21 01:17:18 host systemd[1]: Timed out waiting for device sys-subsystem-net-devices-lo:unbound.device.
-- Subject: Unit sys-subsystem-net-devices-lo:unbound.device has failed
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit sys-subsystem-net-devices-lo:unbound.device has failed.
-- 
-- The result is timeout.
Oct 21 01:17:18 host systemd[1]: sys-subsystem-net-devices-lo:unbound.device: Job sys-subsystem-net-devices-lo:unbound.device/start failed with result 'timeout
Oct 21 01:19:41 host systemd[1]: sys-subsystem-net-devices-lo:unbound.device: Job sys-subsystem-net-devices-lo:unbound.device/start timed out.
Oct 21 01:19:41 host systemd[1]: Timed out waiting for device sys-subsystem-net-devices-lo:unbound.device.
-- Subject: Unit sys-subsystem-net-devices-lo:unbound.device has failed
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit sys-subsystem-net-devices-lo:unbound.device has failed.
-- 
-- The result is timeout.
Oct 21 01:19:41 host systemd[1]: sys-subsystem-net-devices-lo:unbound.device: Job sys-subsystem-net-devices-lo:unbound.device/start failed with result 'timeout
```

If I run the setup script by hand, it works fine.

@copumpkin is this working for you now?
