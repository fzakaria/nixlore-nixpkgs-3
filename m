From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] keybase{,-gui}: 3.0.0 -> 4.1.0
Date: Sun, 14 Jul 2019 13:19:48 +0000
Message-ID: <64375.c511202273@nixpkgs.nixlore.dev>
In-Reply-To: <64375@nixpkgs.nixlore.dev>
References: <64375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64375#issuecomment-511202273
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested as follows:

### preparation

- Verify I'm on the right commit (d365f15ed644f5dfe8dd5098eed6fe87f0338fa1):
  ```
  $ (cd ~/dev/nixos/nixpkgs/ ; git rev-parse HEAD)
  d365f15ed644f5dfe8dd5098eed6fe87f0338fa1
  ```
- Modify `/etc/nixos/configuration.nix` to have
  ```
  services.keybase.enable = true;
  services.kbfs.enable = true;
  # ...
  environment.systemPackages = with pkgs; [
    # ...
    keybase
  ];
  ```
- try to switch with
  ```bash
  sudo nixos-rebuild test -I nixpkgs=~/dev/nixos/nixpkgs/ --upgrade
  ```
That didn't succeed.

output (click to expand)
```
unpacking channels...
building Nix...
building the system configuration...
stopping the following units: accounts-daemon.service, alsa-store.service, audit.service, bluetooth.service, bolt.service, colord.service, cpufreq.service, cups.service, docker.service, docker.socket, kmod-static-nodes.service, network-link-vboxnet0.service, network-local-commands.service, network-manager.service, network-setup.service, nix-daemon.service, nix-daemon.socket, nscd.service, postgresql.service, rngd.service, rtkit-daemon.service, sshd.service, systemd-machined.service, systemd-modules-load.service, systemd-sysctl.service, systemd-timesyncd.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service, udisks2.service, upower.service, vboxnet0.service, wpa_supplicant.service
NOT restarting the following changed units: display-manager.service, getty@tty1.service, systemd-backlight@backlight:intel_backlight.service, systemd-backlight@leds:tpacpi::kbd_backlight.service, systemd-fsck@dev-disk-by\x2duuid-37BB\x2d937E.service, systemd-journal-flush.service, systemd-logind.service, systemd-random-seed.service, systemd-remount-fs.service, systemd-tmpfiles-setup.service, systemd-udev-settle.service, systemd-update-utmp.service, systemd-user-sessions.service, user-runtime-dir@1000.service, user@1000.service
activating the configuration...
removing user ‘sshd’
setting up /etc...
removing obsolete symlink ‘/etc/ssh/moduli’...
removing obsolete symlink ‘/etc/ssh/sshd_config’...
removing obsolete symlink ‘/etc/pam.d/sshd’...
restarting systemd...
reloading user units for das-g...
setting up tmpfiles
reloading the following units: dbus.service, dev-hugepages.mount, dev-mqueue.mount, firewall.service, sys-fs-fuse-connections.mount, sys-kernel-debug.mount
restarting the following units: network-addresses-vboxnet0.service, polkit.service, systemd-journald.service
Job for network-addresses-vboxnet0.service failed because the control process exited with error code.
See "systemctl status network-addresses-vboxnet0.service" and "journalctl -xe" for details.
starting the following units: accounts-daemon.service, alsa-store.service, audit.service, bluetooth.service, bolt.service, colord.service, cpufreq.service, cups.service, docker.socket, kmod-static-nodes.service, network-link-vboxnet0.service, network-local-commands.service, network-manager.service, network-setup.service, nix-daemon.socket, nscd.service, postgresql.service, rngd.service, rtkit-daemon.service, systemd-machined.service, systemd-modules-load.service, systemd-sysctl.service, systemd-timesyncd.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, udisks2.service, upower.service, vboxnet0.service, wpa_supplicant.service
Job for network-link-vboxnet0.service failed because the control process exited with error code.
See "systemctl status network-link-vboxnet0.service" and "journalctl -xe" for details.
the following new units were started: NetworkManager-dispatcher.service, systemd-hostnamed.service
warning: the following units failed: network-addresses-vboxnet0.service, network-link-vboxnet0.service

● network-addresses-vboxnet0.service - Address configuration of vboxnet0
   Loaded: loaded (/nix/store/fdy5ga790g4ridaf7dpm9za3l6ypbvaa-unit-network-addresses-vboxnet0.service/network-addresses-vboxnet0.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Sun 2019-07-14 15:10:57 CEST; 1s ago
  Process: 4408 ExecStop=/nix/store/agfhqiv3vniy8bqlpxvfy3gzlsc41inh-unit-script-network-addresses-vboxnet0-pre-stop (code=exited, status=0/SUCCESS)
  Process: 4476 ExecStart=/nix/store/9m4zjwp20vgfjhs0jm1qs0lqr0mmlx8a-unit-script-network-addresses-vboxnet0-start (code=exited, status=1/FAILURE)
 Main PID: 4476 (code=exited, status=1/FAILURE)

Jul 14 15:10:57 nixos systemd[1]: Starting Address configuration of vboxnet0...
Jul 14 15:10:57 nixos 9m4zjwp20vgfjhs0jm1qs0lqr0mmlx8a-unit-script-network-addresses-vboxnet0-start[4476]: adding address 192.168.56.1/24... 'ip addr add 192.168.56.1/24 dev vboxnet0' failed: Cannot find device "vboxnet0"
Jul 14 15:10:57 nixos systemd[1]: network-addresses-vboxnet0.service: Main process exited, code=exited, status=1/FAILURE
Jul 14 15:10:57 nixos systemd[1]: network-addresses-vboxnet0.service: Failed with result 'exit-code'.
Jul 14 15:10:57 nixos systemd[1]: Failed to start Address configuration of vboxnet0.

● network-link-vboxnet0.service - Link configuration of vboxnet0
   Loaded: loaded (/nix/store/px0cd8sni5ppcdmrcnk6yiqghndfyv2r-unit-network-link-vboxnet0.service/network-link-vboxnet0.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Sun 2019-07-14 15:10:57 CEST; 1s ago
  Process: 4489 ExecStart=/nix/store/605c5v3wfrh93nw003irxl3hxpz0yc09-unit-script-network-link-vboxnet0-start (code=exited, status=1/FAILURE)
 Main PID: 4489 (code=exited, status=1/FAILURE)

Jul 14 15:10:57 nixos systemd[1]: Starting Link configuration of vboxnet0...
Jul 14 15:10:57 nixos 605c5v3wfrh93nw003irxl3hxpz0yc09-unit-script-network-link-vboxnet0-start[4489]: Configuring link...
Jul 14 15:10:57 nixos 605c5v3wfrh93nw003irxl3hxpz0yc09-unit-script-network-link-vboxnet0-start[4489]: bringing up interface... Cannot find device "vboxnet0"
Jul 14 15:10:57 nixos 605c5v3wfrh93nw003irxl3hxpz0yc09-unit-script-network-link-vboxnet0-start[4489]: failed
Jul 14 15:10:57 nixos systemd[1]: network-link-vboxnet0.service: Main process exited, code=exited, status=1/FAILURE
Jul 14 15:10:57 nixos systemd[1]: network-link-vboxnet0.service: Failed with result 'exit-code'.
Jul 14 15:10:57 nixos systemd[1]: Failed to start Link configuration of vboxnet0.
warning: error(s) occurred while switching to the new configuration
```
So I did
```bash
sudo nixos-rebuild boot -p test -I nixpkgs=~/dev/nixos/nixpkgs/
```
and then rebooted into the resulting profile.

### tests done
(after rebooting into the `test` profile)

- [x] check that `keybase --version` reports 4.1.0
- [x] check that `keybase` without arguments lists usage info
- [x] started keybase-gui (as I had forgotten to add it to the `configuration.nix`, through `nix run -f ~/dev/nixos/nixpkgs/ keybase-gui -c keybase-gui`)
- [x] check that keybase-gui reports version 4.1.0-something
- [x] clicked around in GUI so see whether things seem to work
- [x] check whether the content I had stored in by keybase account is available at `~/keybase`

:+1:
