From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add module
Date: Tue, 23 Aug 2016 14:58:28 +0000
Message-ID: <17933.c241759707@nixpkgs.nixlore.dev>
In-Reply-To: <17933@nixpkgs.nixlore.dev>
References: <17933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17933#issuecomment-241759707
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. In this case you _do want_ `Type=oneshot`. It's not a daemon like dhcpd. It's a oneshot set of commands. It's similar to any of these units, which are also oneshot:

```
$ grep -rl oneshot
nixos/modules/virtualisation/rkt.nix
nixos/modules/virtualisation/azure-agent.nix
nixos/modules/virtualisation/libvirtd.nix
nixos/modules/virtualisation/brightbox-image.nix
nixos/modules/virtualisation/google-compute-image.nix
nixos/modules/virtualisation/azure-image.nix
nixos/modules/virtualisation/ec2-data.nix
nixos/modules/virtualisation/virtualbox-host.nix
nixos/modules/virtualisation/containers.nix
nixos/modules/services/databases/redis.nix
nixos/modules/services/computing/torque/mom.nix
nixos/modules/services/computing/torque/server.nix
nixos/modules/services/hardware/amd-hybrid-graphics.nix
nixos/modules/services/hardware/nvidia-optimus.nix
nixos/modules/services/hardware/tlp.nix
nixos/modules/services/amqp/activemq/default.nix
nixos/modules/services/networking/softether.nix
nixos/modules/services/networking/networkmanager.nix
nixos/modules/services/networking/firewall.nix
nixos/modules/services/networking/fan.nix
nixos/modules/services/networking/nat.nix
nixos/modules/services/web-servers/tomcat.nix
nixos/modules/services/network-filesystems/nfsd.nix
nixos/modules/services/system/cloud-init.nix
nixos/modules/services/security/fprot.nix
nixos/modules/services/mail/dspam.nix
nixos/modules/services/audio/mopidy.nix
nixos/modules/services/audio/alsa.nix
nixos/modules/services/cluster/kubernetes.nix
nixos/modules/services/monitoring/ups.nix
nixos/modules/services/monitoring/apcupsd.nix
nixos/modules/services/monitoring/das_watchdog.nix
nixos/modules/services/desktops/profile-sync-daemon.nix
nixos/modules/services/misc/gitolite.nix
nixos/modules/services/misc/sundtek.nix
nixos/modules/tasks/cpu-freq.nix
nixos/modules/tasks/swraid.nix
nixos/modules/tasks/filesystems.nix
nixos/modules/tasks/network-interfaces.nix
nixos/modules/tasks/filesystems/zfs.nix
nixos/modules/tasks/network-interfaces-scripted.nix
nixos/modules/system/boot/systemd-unit-options.nix
nixos/modules/system/boot/kexec.nix
nixos/modules/system/boot/networkd.nix
nixos/modules/system/boot/shutdown.nix
nixos/modules/system/boot/systemd.nix
nixos/modules/security/acme.nix
nixos/modules/security/audit.nix
nixos/modules/security/grsecurity.nix
nixos/modules/security/apparmor.nix
nixos/modules/programs/xfs_quota.nix
nixos/modules/installer/tools/auto-upgrade.nix
nixos/modules/config/swap.nix
nixos/modules/config/zram.nix
nixos/modules/config/power-management.nix
```
