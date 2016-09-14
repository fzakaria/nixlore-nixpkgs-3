From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Losing audio on the host when VirtualBox is installed
Date: Wed, 14 Sep 2016 10:27:09 +0000
Message-ID: <15005.c246970503@nixpkgs.nixlore.dev>
In-Reply-To: <15005@nixpkgs.nixlore.dev>
References: <15005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15005#issuecomment-246970503
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig I'm only talking about the host, right.

```
$ systemd-analyze blame
         30.398s vboxnet0.service
          4.839s user@1000.service
```

```
$ journalctl --boot
[...]
sept. 14 10:19:34 luz4 ntpd[792]: new interface(s) found: waking up resolver
sept. 14 10:19:36 luz4 systemd[1]: Time has been changed
sept. 14 10:19:37 luz4 ntpd[792]: Listen normally on 8 wlp4s0 [fe80::9b7a:fd5:f318:7cec%3]:123
sept. 14 10:19:37 luz4 ntpd[792]: new interface(s) found: waking up resolver
sept. 14 10:19:59 luz4 vboxnet0-start[919]: VBoxManage: error: Failed to create the VirtualBox object!
sept. 14 10:19:59 luz4 vboxnet0-start[919]: VBoxManage: error: Code NS_BASE_STREAM_WOULD_BLOCK (0x80470007) - Stream operation would block (
sept. 14 10:19:59 luz4 vboxnet0-start[919]: VBoxManage: error: Most likely, the VirtualBox COM server is not running or failed to start.
sept. 14 10:19:59 luz4 systemd[1]: vboxnet0.service: Main process exited, code=exited, status=1/FAILURE
sept. 14 10:19:59 luz4 systemd[1]: Failed to start VirtualBox vboxnet0 Interface.
sept. 14 10:19:59 luz4 systemd[1]: vboxnet0.service: Unit entered failed state.
sept. 14 10:19:59 luz4 systemd[1]: vboxnet0.service: Failed with result 'exit-code'.
sept. 14 10:20:28 luz4 systemd-udevd[609]: seq 1250 '/devices/pci0000:00/0000:00:02.0' is taking a long time
sept. 14 10:20:28 luz4 systemd-udevd[609]: seq 1321 '/devices/pci0000:00/0000:00:1f.3' is taking a long time
sept. 14 10:20:58 luz4 systemd[1]: sys-subsystem-net-devices-vboxnet0.device: Job sys-subsystem-net-devices-vboxnet0.device/start timed out.
sept. 14 10:20:58 luz4 systemd[1]: Timed out waiting for device sys-subsystem-net-devices-vboxnet0.device.
sept. 14 10:20:58 luz4 systemd[1]: Dependency failed for Link configuration of vboxnet0.
sept. 14 10:20:58 luz4 systemd[1]: network-link-vboxnet0.service: Job network-link-vboxnet0.service/start failed with result 'dependency'.
sept. 14 10:20:58 luz4 systemd[1]: Dependency failed for Address configuration of vboxnet0.
sept. 14 10:20:58 luz4 systemd[1]: network-addresses-vboxnet0.service: Job network-addresses-vboxnet0.service/start failed with result 'depe
sept. 14 10:20:58 luz4 systemd[1]: sys-subsystem-net-devices-vboxnet0.device: Job sys-subsystem-net-devices-vboxnet0.device/start failed wit
sept. 14 10:20:58 luz4 systemd[1]: Reached target All Network Interfaces.
[...]
sept. 14 10:20:59 luz4 systemd[1]: Startup finished in 7.697s (kernel) + 1min 30.525s (userspace) = 1min 49.512s.
sept. 14 10:21:00 luz4 cupsd[1233]: Expiring subscriptions...
sept. 14 10:21:00 luz4 cupsd[1233]: REQUEST localhost - - "POST / HTTP/1.1" 200 349 Create-Printer-Subscriptions successful-ok
sept. 14 10:21:00 luz4 cupsd[1233]: REQUEST localhost - - "POST / HTTP/1.1" 200 176 Create-Printer-Subscriptions successful-ok
sept. 14 10:21:01 luz4 cupsd[1233]: Expiring subscriptions...
sept. 14 10:21:31 luz4 cupsd[1233]: Saving subscriptions.conf...
sept. 14 10:21:31 luz4 cupsd[1233]: Expiring subscriptions...
sept. 14 10:22:28 luz4 systemd-udevd[609]: seq 1250 '/devices/pci0000:00/0000:00:02.0' killed
sept. 14 10:22:28 luz4 systemd-udevd[609]: seq 1321 '/devices/pci0000:00/0000:00:1f.3' killed
sept. 14 10:22:28 luz4 kernel: snd_soc_skl 0000:00:1f.3: failed to add i915 component master (-19)
sept. 14 10:22:28 luz4 kernel: i915 0000:00:02.0: enabling device (0006 -> 0007)
sept. 14 10:22:28 luz4 systemd-udevd[609]: worker [618] terminated by signal 9 (Killed)
sept. 14 10:22:28 luz4 systemd-udevd[609]: worker [618] failed while handling '/devices/pci0000:00/0000:00:1f.3'
```
