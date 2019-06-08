From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos tries to start/stop "-.mount" target
Date: Sat, 08 Jun 2019 13:06:29 +0000
Message-ID: <4002.c500122795@nixpkgs.nixlore.dev>
In-Reply-To: <4002@nixpkgs.nixlore.dev>
References: <4002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4002#issuecomment-500122795
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a `nixos-rebuild switch`:

```
created 14795 symlinks in user environment
gtk-update-icon-cache: Cache file created successfully.
gtk-update-icon-cache: Cache file created successfully.
building '/nix/store/l818nc28zgh2cl35wjj6dqiip3wq1007-dbus-1.drv'...
building '/nix/store/7jqjdsgk21q9jffp397xvkygr2fq91x7-set-environment.drv'...
building '/nix/store/nibg8833dsm71y792aqvklrgc6lr5v7a-unit-polkit.service.drv'...
building '/nix/store/7jdlb1pv28f6jhnnnn8fiznvffvj7mbc-unit-systemd-fsck-.service.drv'...
building '/nix/store/79pxhqgjgzi900k42dw3k3zq91v539ay-unit-dbus.service.drv'...
building '/nix/store/f1yppn1agksyz7qqrvmmpza1mfk5bbck-unit-dbus.service.drv'...
building '/nix/store/nrf5l3vnzvsrcwhm6mhkarhbccwjz04z-etc-profile.drv'...
building '/nix/store/ghc3pyqr4rc957ml273bgl3c724hygjp-unit-emacs.service.drv'...
building '/nix/store/8kdxvy66dyhfin10gkh158ri7s30qfdz-system-units.drv'...
building '/nix/store/sj39yhssqsw4lmxkqaqjq75rm75m9bsn-user-units.drv'...
building '/nix/store/42v5j2ayv7hnk5h7phy4vdm2vis3j247-etc.drv'...
building '/nix/store/cszks8f6wf9wk8zzv3a9akkyx4lbv852-nixos-system-nixos-19.03.172837.6c3826d1c93.drv'...
updating GRUB 2 menu...
grub-probe: error: cannot find a GRUB drive for /dev/sdd1.  Check your device.map.
Found Arch Linux on /dev/sdc3
stopping the following units: acpid.service, alsa-store.service, audit.service, cpufreq.service, cups.service, docker.service, docker.socket, kmod-static-nodes.service, network-link-vboxnet0.service, network-local-commands.service, network-setup.service, nfs-idmapd.service, nfs-mountd.service, nfs-server.service, nix-daemon.service, nix-daemon.socket, nscd.service, rngd.service, rpc-statd-notify.service, rpc-statd.service, rpcbind.service, rpcbind.socket, rtkit-daemon.service, systemd-machined.service, systemd-modules-load.service, systemd-sysctl.service, systemd-timesyncd.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service, vboxnet0.service
NOT restarting the following changed units: display-manager.service, getty@tty1.service, libvirt-guests.service, libvirtd.service, systemd-fsck@dev-disk-by\x2duuid-35375d90\x2d1dc3\x2d4709\x2d9c42\x2d49be406c9db6.service, systemd-fsck@dev-disk-by\x2duuid-AA07\x2d20AD.service, systemd-fsck@dev-disk-by\x2duuid-deb25ea3\x2d6f4a\x2d4d9a\x2d9028\x2d0fc653b48732.service, systemd-fsck@dev-disk-by\x2duuid-ecacdbae\x2d1af5\x2d45d9\x2d8bdb\x2d6cc8a0e1d233.service, systemd-journal-flush.service, systemd-logind.service, systemd-random-seed.service, systemd-remount-fs.service, systemd-tmpfiles-setup.service, systemd-udev-settle.service, systemd-update-utmp.service, systemd-user-sessions.service, user-runtime-dir@1000.service, user@1000.service
activating the configuration...
setting up /etc...
removing obsolete symlink ‘/etc/nvidia/nvidia-application-profiles-rc’...
restarting systemd...
reloading user units for chris...
setting up tmpfiles
reloading the following units: dbus.service, dev-hugepages.mount, dev-mqueue.mount, firewall.service, proc-fs-nfsd.mount, sys-fs-fuse-connections.mount, sys-kernel-debug.mount, var-lib-nfs-rpc_pipefs.mount
restarting the following units: dhcpcd.service, network-addresses-vboxnet0.service, polkit.service, sshd.service, systemd-journald.service, wpa_supplicant.service
Job for network-addresses-vboxnet0.service failed because the control process exited with error code.
See "systemctl status network-addresses-vboxnet0.service" and "journalctl -xe" for details.
starting the following units: alsa-store.service, audit.service, cpufreq.service, cups.service, docker.socket, kmod-static-nodes.service, network-link-vboxnet0.service, network-local-commands.service, network-setup.service, nfs-idmapd.service, nfs-mountd.service, nfs-server.service, nix-daemon.socket, nscd.service, rngd.service, rpc-statd-notify.service, rpc-statd.service, rpcbind.socket, rtkit-daemon.service, systemd-machined.service, systemd-modules-load.service, systemd-sysctl.service, systemd-timesyncd.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, vboxnet0.service
Failed to start local-fs.target: Unit -.mount is masked.
Job for network-link-vboxnet0.service failed because the control process exited with error code.
See "systemctl status network-link-vboxnet0.service" and "journalctl -xe" for details.
warning: the following units failed: network-addresses-vboxnet0.service, network-link-vboxnet0.service

● network-addresses-vboxnet0.service - Address configuration of vboxnet0
   Loaded: loaded (/nix/store/qdjka7ysi1r5pm2qxivfxs6sp16nh440-unit-network-addresses-vboxnet0.service/network-addresses-vboxnet0.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Sat 2019-06-08 13:02:31 GMT; 3s ago
  Process: 15074 ExecStop=/nix/store/1cr9isn5l3w1lkdg2p672pkjyl8a8nvq-unit-script-network-addresses-vboxnet0-pre-stop (code=exited, status=0/SUCCESS)
  Process: 15383 ExecStart=/nix/store/avq00fjpgkgb0dcyf3py4ipdrjs486vq-unit-script-network-addresses-vboxnet0-start (code=exited, status=1/FAILURE)
 Main PID: 15383 (code=exited, status=1/FAILURE)

Jun 08 13:02:31 nixos systemd[1]: Starting Address configuration of vboxnet0...
Jun 08 13:02:31 nixos avq00fjpgkgb0dcyf3py4ipdrjs486vq-unit-script-network-addresses-vboxnet0-start[15383]: adding address 192.168.56.1/24... 'ip addr add 192.168.56.1/24 dev vboxnet0' failed: Cannot find device "vboxnet0"
Jun 08 13:02:31 nixos systemd[1]: network-addresses-vboxnet0.service: Main process exited, code=exited, status=1/FAILURE
Jun 08 13:02:31 nixos systemd[1]: network-addresses-vboxnet0.service: Failed with result 'exit-code'.
Jun 08 13:02:31 nixos systemd[1]: Failed to start Address configuration of vboxnet0.

● network-link-vboxnet0.service - Link configuration of vboxnet0
   Loaded: loaded (/nix/store/7nz5xjf3a85p5wg252g0v1q2gz6sc8kk-unit-network-link-vboxnet0.service/network-link-vboxnet0.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Sat 2019-06-08 13:02:31 GMT; 3s ago
  Process: 15356 ExecStart=/nix/store/acvk4yj902r96a0w5j8y3ivwqpjw8ddk-unit-script-network-link-vboxnet0-start (code=exited, status=1/FAILURE)
 Main PID: 15356 (code=exited, status=1/FAILURE)

Jun 08 13:02:31 nixos systemd[1]: Starting Link configuration of vboxnet0...
Jun 08 13:02:31 nixos acvk4yj902r96a0w5j8y3ivwqpjw8ddk-unit-script-network-link-vboxnet0-start[15356]: Configuring link...
Jun 08 13:02:31 nixos acvk4yj902r96a0w5j8y3ivwqpjw8ddk-unit-script-network-link-vboxnet0-start[15356]: bringing up interface... Cannot find device "vboxnet0"
Jun 08 13:02:31 nixos acvk4yj902r96a0w5j8y3ivwqpjw8ddk-unit-script-network-link-vboxnet0-start[15356]: failed
Jun 08 13:02:31 nixos systemd[1]: network-link-vboxnet0.service: Main process exited, code=exited, status=1/FAILURE
Jun 08 13:02:31 nixos systemd[1]: network-link-vboxnet0.service: Failed with result 'exit-code'.
Jun 08 13:02:31 nixos systemd[1]: Failed to start Link configuration of vboxnet0.
warning: error(s) occurred while switching to the new configuration
```

Attempt 2:
```
sudo  nixos-rebuild switch
building Nix...
building the system configuration...
updating GRUB 2 menu...
grub-probe: error: cannot find a GRUB drive for /dev/sdd1.  Check your device.map.
Found Arch Linux on /dev/sdc3
activating the configuration...
setting up /etc...
reloading user units for chris...
setting up tmpfiles
Failed to start local-fs.target: Unit -.mount is masked.
warning: error(s) occurred while switching to the new configuration
```

Attempt 3
```
sudo  nixos-rebuild switch
building Nix...
building the system configuration...
updating GRUB 2 menu...
grub-probe: error: cannot find a GRUB drive for /dev/sdd1.  Check your device.map.
Found Arch Linux on /dev/sdc3
activating the configuration...
setting up /etc...
reloading user units for chris...
setting up tmpfiles
Failed to start local-fs.target: Unit home-chris-chrishomeold.mount is masked.
warning: error(s) occurred while switching to the new configuration
```
