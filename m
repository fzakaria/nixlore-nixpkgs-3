From: "Yury-Zakharov" <Yury-Zakharov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild results in system shutdown
Date: Wed, 01 Mar 2017 23:01:36 +0000
Message-ID: <23357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23357
X-GitHub-Login: Yury-Zakharov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Running sudo nixos-rebuild results in system shutdown.
Here is the output:

> building Nix...
> building the system configuration...
> stopping the following units: -.slice, acpid.service, alsa-store.service, cpufreq.service, cups.service, dbus-org.bluez.service, ip-up.target, kmod-static-nodes.service, network-local-commands.service, network-setup.service, nix-daemon.service, nix-daemon.socket, nscd.service, ntpd.service, rtkit-daemon.service, systemd-modules-load.service, systemd-sysctl.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service, systemd-vconsole-setup.service, udisks2.service, upower.service, wpa_supplicant.service
> /nix/store/7477602hk149iq631fyf0dvn28gf0zf0-nixpkgs-17.09pre102350.fa03b82/nixpkgs/nixos/modules/installer/tools/nixos-rebuild.sh: line 235:  3106 Hangup                  "$@"
> 
> 

### Steps to reproduce
sudo nixos-rebuild


## Technical details

* System: 16.03pre73106.b1dca6c (Emu)
* Nix version: nix-env (Nix) 1.10
* Nixpkgs version: 17.03pre101839.53a2baa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23357
