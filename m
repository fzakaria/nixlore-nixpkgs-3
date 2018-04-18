From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild switch --upgrade` over ssh may put system into an unusable state
Date: Wed, 18 Apr 2018 18:54:34 +0000
Message-ID: <39118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39118
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Upgrading with `nixos-rebuild switch --upgrade` may put system into an unusable state by disabling services and terminating the SSH session, thus killing the `rebuild` process(?)

```
$ sudo nixos-rebuild switch --upgrade
unpacking channels...
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/ngm996cnslb1yz15g09hcd8bzhsln138-system-path.drv
  /nix/store/0b3agdfcv1ax3qn9a2bi4ri4c5a0wrpm-dbus-1.drv
  /nix/store/bcy7asyvxa5xza1bdy5ph8qx0viadfmr-unit-dbus.service.drv
  /nix/store/8v6mdb50nbr73x3k18v39cg2wyiahbn0-user-units.drv
  /nix/store/i3q3ycxzpnqyy811c4l67p75pbl5spvp-unit-polkit.service.drv
  /nix/store/rp6j33aazxv86pm5j6r4apc9pqknpdib-unit-systemd-fsck-.service.drv
  /nix/store/hpgr2fllnbmmjhpb74ip1wlb8zrj63y2-system-units.drv
  /nix/store/yc462a9jb3qwsc9yfygdwcyk35krbssd-etc.drv
  /nix/store/8hl7rjwzd27zasf87nxlj6jkwfcpkmpv-nixos-system-shirobox-18.09pre137207.92f0d31b949.drv
these paths will be fetched (194.31 MiB download, 1694.29 MiB unpacked):
  /nix/store/3cv3s9lv79qjkqyafbclbk03gz5z813w-ghc-8.2.2
  /nix/store/9vgm81xw5z9psmizacwbi83c88xabam8-clang-wrapper-5.0.1
  /nix/store/nz60fx1vyva1a2rsw0jp0qsrjq91xhbw-clang-5.0.1
copying path '/nix/store/3cv3s9lv79qjkqyafbclbk03gz5z813w-ghc-8.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/nz60fx1vyva1a2rsw0jp0qsrjq91xhbw-clang-5.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9vgm81xw5z9psmizacwbi83c88xabam8-clang-wrapper-5.0.1' from 'https://cache.nixos.org'...
building '/nix/store/ngm996cnslb1yz15g09hcd8bzhsln138-system-path.drv'...
Use of uninitialized value $propagated in split at /nix/store/9g4wc31j7a2xp22xpgwr0qssfxahxdzl-builder.pl line 146.
created 6358 symlinks in user environment
building '/nix/store/0b3agdfcv1ax3qn9a2bi4ri4c5a0wrpm-dbus-1.drv'...
building '/nix/store/i3q3ycxzpnqyy811c4l67p75pbl5spvp-unit-polkit.service.drv'...
building '/nix/store/rp6j33aazxv86pm5j6r4apc9pqknpdib-unit-systemd-fsck-.service.drv'...
building '/nix/store/bcy7asyvxa5xza1bdy5ph8qx0viadfmr-unit-dbus.service.drv'...
building '/nix/store/hpgr2fllnbmmjhpb74ip1wlb8zrj63y2-system-units.drv'...
building '/nix/store/8v6mdb50nbr73x3k18v39cg2wyiahbn0-user-units.drv'...
building '/nix/store/yc462a9jb3qwsc9yfygdwcyk35krbssd-etc.drv'...
building '/nix/store/8hl7rjwzd27zasf87nxlj6jkwfcpkmpv-nixos-system-shirobox-18.09pre137207.92f0d31b949.drv'...
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
	LANGUAGE = (unset),
	LC_ALL = (unset),
	LANG = "en_GB.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").
stopping the following units: audit.service, cpufreq.service, kmod-static-nodes.service, network-link-enp24s0.service, network-local-commands.service, network-setup.service, nix-daemon.service, nix-daemon.socket, nscd.service, rngd.service, rtkit-daemon.service, samba-nmbd.service, samba-smbd.service, samba-winbindd.service, system.slice, systemd-modules-load.service, systemd-sysctl.service, systemd-timesyncd.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-settle.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service, transmission.service, zfs-import-sb.service, zfs-scrub.timer, zfs-snapshot-daily.timer, zfs-snapshot-frequent.timer, zfs-snapshot-hourly.timer, zfs-snapshot-monthly.timer, zfs-snapshot-weekly.timer
Connection to 192.168.1.5 closed by remote host.
Connection to 192.168.1.5 closed.
```

### Steps to reproduce

No idea. I ran `nixos-rebuild switch --upgrade` over a ssh session.

## Technical details

> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the results.

Can’t access my machine now.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39118
