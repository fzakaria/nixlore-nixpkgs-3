From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Delete systemConfig kernel parameter?
Date: Wed, 24 Apr 2019 20:52:08 +0000
Message-ID: <60184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60184
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on booting my Chromebook, @grahamc, @cleverca22, @samueldr, @lheckemann and me noticed that lot of scripts (for example the bit that generates GRUB `menuentry`s) set the kernel parameter `systemConfig=${config.system.build.toplevel}` but nothing appears to use it.

We should find out what it was good for, when the last use case was removed, whether it's still desired and thus whether we should remove it everywhere. 

Uses in nixpkgs commit 05a53ecd827c5910e34171e7681c56913b29add1:

```
% git grep systemConfig
nixos/modules/installer/cd-dvd/system-tarball-fuloong2f.nix:      init=/boot/init systemConfig=/boot/init ${toString config.boot.kernelParams}
nixos/modules/installer/cd-dvd/system-tarball-pc.nix:      append ip=dhcp nfsroot=/home/pcroot systemConfig=${config.system.build.toplevel} init=${config.system.build.toplevel}/init rw
nixos/modules/installer/cd-dvd/system-tarball-pc.nix:      append initrd=initrd ip=dhcp nfsroot=/home/pcroot systemConfig=${config.system.build.toplevel} init=${config.system.build.toplevel}/init rw
nixos/modules/misc/crashdump.nix:        --command-line="systemConfig=$(readlink -f /run/current-system) init=$(readlink -f /run/current-system/init) irqpoll maxcpus=1 reset_devices ${kernelParams}"
nixos/modules/profiles/docker-container.nix:    ln -fs $systemConfig/init /init
nixos/modules/system/activation/activation-script.nix:            systemConfig=@out@
nixos/modules/system/activation/activation-script.nix:            # The readlink is there to ensure that when $systemConfig = /system
nixos/modules/system/activation/activation-script.nix:            ln -sfn "$(readlink -f "$systemConfig")" /run/current-system
nixos/modules/system/activation/top-level.nix:      substituteInPlace $out/init --subst-var-by systemConfig $out
nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh:    echo "  APPEND systemConfig=$path init=$path/init $extraParams"
nixos/modules/system/boot/loader/grub/install-grub.pl:        "systemConfig=" . Cwd::abs_path($path) . " " .
nixos/modules/system/boot/loader/init-script/init-script-builder.sh:      echo "export systemConfig=$(readlink -f $path)"
nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py:    kernel_params = "systemConfig=%s init=%s/init " % (generation_dir, generation_dir)
nixos/modules/system/boot/stage-2-init.sh:systemConfig=@systemConfig@
nixos/modules/system/boot/stage-2-init.sh:echo "booting system configuration $systemConfig" > /dev/kmsg
nixos/modules/system/boot/stage-2-init.sh:$systemConfig/activate
nixos/modules/system/boot/stage-2-init.sh:ln -sfn "$systemConfig" /run/booted-system
nixos/modules/virtualisation/lxc.nix:    systemConfig =
nixos/modules/virtualisation/lxc.nix:    environment.etc."lxc/lxc.conf".text = cfg.systemConfig;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60184
