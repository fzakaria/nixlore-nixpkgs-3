From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/activation for users in a nixos-upgrade.service
Date: Tue, 02 Oct 2018 06:26:23 +0000
Message-ID: <47648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47648
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After #46851 things seems to be fine overall. But I was a bit surprised this morning when I found this in my journal:
```
Oct 02 05:19:31 kodi laakj7azpppvfnzn14qmhg4906ixj37l-unit-script-nixos-upgrade-start[23495]: activating the configuration...
Oct 02 05:19:31 kodi laakj7azpppvfnzn14qmhg4906ixj37l-unit-script-nixos-upgrade-start[23495]: setting up /etc...
Oct 02 05:19:31 kodi laakj7azpppvfnzn14qmhg4906ixj37l-unit-script-nixos-upgrade-start[23495]: restarting systemd...
Oct 02 05:19:32 kodi laakj7azpppvfnzn14qmhg4906ixj37l-unit-script-nixos-upgrade-start[23495]: reloading user units for kodi...
Oct 02 05:19:32 kodi laakj7azpppvfnzn14qmhg4906ixj37l-unit-script-nixos-upgrade-start[23495]: Can't exec "su": No such file or directory at /nix/store/zxlqpnv6h9njnvyhix4dz1vgbyymxd2d-nixos-system-kodi-18.09beta668.10eec001313/bin/switch-to-configuration line 422, <$listActiveUsers> line 1.
Oct 02 05:19:32 kodi laakj7azpppvfnzn14qmhg4906ixj37l-unit-script-nixos-upgrade-start[23495]: setting up tmpfiles
Oct 02 05:19:32 kodi laakj7azpppvfnzn14qmhg4906ixj37l-unit-script-nixos-upgrade-start[23495]: reloading the following units: dbus.service, dev-hugepages.mount, dev-mqueue.mount, firewall.service, sys-kernel-debug.mount, var-lib-nfs-rpc_pipefs.mount
Oct 02 05:19:32 kodi laakj7azpppvfnzn14qmhg4906ixj37l-unit-script-nixos-upgrade-start[23495]: restarting the following units: dhcpcd.service, polkit.service, sshd.service, systemd-journald.service
Oct 02 05:19:35 kodi laakj7azpppvfnzn14qmhg4906ixj37l-unit-script-nixos-upgrade-start[23495]: starting the following units: audit.service, cpufreq.service, kmod-static-nodes.service, network-local-commands.service, network-setup.service, nix-daemon.socket, nscd.service, rngd.service, rpc-statd-notify.service, rpcbind.socket, systemd-modules-load.service, systemd-sysctl.service, systemd-timesyncd.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-settle.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket
Oct 02 05:19:37 kodi laakj7azpppvfnzn14qmhg4906ixj37l-unit-script-nixos-upgrade-start[23495]: the following new units were started: systemd-tmpfiles-clean.service
Oct 02 05:19:37 kodi nixos[8091]: finished switching to system configuration /nix/store/zxlqpnv6h9njnvyhix4dz1vgbyymxd2d-nixos-system-kodi-18.09beta668.10eec001313
```
### Steps to reproduce
I run the nixos-18.09 channel on a box and it did an automatic upgrade during the night.

The line in the resulting perl-script `/nix/store/zxlqpnv6h9njnvyhix4dz1vgbyymxd2d-nixos-system-kodi-18.09beta668.10eec001313/bin/switch-to-configuration` looks like this on line 422:
```
system("su", "-s", "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh", "-l", $name, "-c", "XDG_RUNTIME_DIR=/run/user/$uid /nix/store/af8i1spfq4mf6ihjgg05qwnngqc669mp-systemd-239/bin/systemctl --user daemon-reload");
```
We should probably make sure that `su` has a full path.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.10, NixOS, 18.09beta668.10eec001313 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09beta609.3768913cc9e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

cc @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47648
