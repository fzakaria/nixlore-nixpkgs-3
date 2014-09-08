From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos tries to start/stop "-.mount" target
Date: Mon, 08 Sep 2014 00:54:40 +0000
Message-ID: <4002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4002
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After creating a vanilla gce nixos image and booting it, I copy over /etc/nixos/connfiguration.nix and run nixos-rebuild. My server is running nixos-14.04 (not unstable), if that matters.

After building all the required paths, I get this output:

```
updating GRUB 2 menu...
stopping the following units: -.mount, firewall.service, local-fs.target, network-interfaces.target, nix-daemon.service, nix-daemon.socket, nscd.service, remote-fs.target, systemd-modules-load.service
Failed to stop -.mount: Operation refused, unit -.mount may be requested by dependency only.
activating the configuration...
setting up /etc...
restarting the following units: sshd.service
starting the following units: -.mount, default.target, getty.target, ip-up.target, local-fs.target, multi-user.target, network-interfaces.target, network-online.target, network.target, nix-daemon.socket, nscd.service, paths.target, remote-fs.target, slices.target, sockets.target, swap.target, systemd-modules-load.service, timers.target
Failed to start -.mount: Operation refused, unit -.mount may be requested by dependency only.
the following new units were started: alsa-store.service, getty@tty1.service, serial-getty@ttyS0.service, system-getty.slice, system-serial\x2dgetty.slice
```

I'm not entirely sure _why_ the mount settings for "/" have changed. There's only one disk attached, and when I reboot, it's still mounted on "/" just fine. And after rebooting, this error doesn't happen again. So it's not a big deal, but the error should probably be suppressed somehow.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4002
