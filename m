From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild --switch` too slow, tracking issue
Date: Sun, 14 Apr 2019 18:15:14 +0000
Message-ID: <57477.c483033264@nixpkgs.nixlore.dev>
In-Reply-To: <57477@nixpkgs.nixlore.dev>
References: <57477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57477#issuecomment-483033264
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wrote a little script to minimize `module-list.nix` by removing everything that wasn't necessary:
```bash
for i in $(seq $(( $(cat module-list.nix | wc -l) - 1 )) -1 2); do
  echo $i
  if nix-instantiate ../lib/eval-config.nix --arg system 'builtins.currentSystem' --arg modules '[ ./configuration.nix ]' --arg baseModules "$(cat module-list.nix | sed ${i}d)" -A config.system.build.toplevel; then
    sed -i ${i}d module-list.nix
  fi
done
```
I put a minimal `configuration.nix` in `~/src/nixpkgs/nixos/modules`
```nix
{
  boot.loader.grub.device = "nodev";
  fileSystems."/".device = "x";
}
```
Then
```bash
$ cd ~/src/nixpkgs/nixos/modules
$ ./minimize-modules
$ ./minimize-modules
```
I needed two runs because of module dependencies from earlier to later modules in the list.

The resulting `module-list.nix` consists of only 154 out of the original 890 modules:
```nix
[
  ./config/xdg/autostart.nix
  ./config/xdg/icons.nix
  ./config/xdg/menus.nix
  ./config/xdg/mime.nix
  ./config/i18n.nix
  ./config/krb5/default.nix
  ./config/ldap.nix
  ./config/networking.nix
  ./config/nsswitch.nix
  ./config/power-management.nix
  ./config/pulseaudio.nix
  ./config/shells-environment.nix
  ./config/swap.nix
  ./config/sysctl.nix
  ./config/system-environment.nix
  ./config/system-path.nix
  ./config/users-groups.nix
  ./hardware/all-firmware.nix
  ./hardware/ckb-next.nix
  ./i18n/input-method/default.nix
  ./i18n/input-method/ibus.nix
  ./misc/assertions.nix
  ./misc/documentation.nix
  ./misc/extra-arguments.nix
  ./misc/ids.nix
  ./misc/lib.nix
  ./misc/label.nix
  ./misc/meta.nix
  ./misc/nixpkgs.nix
  ./misc/version.nix
  ./programs/bash/bash.nix
  ./programs/shadow.nix
  ./programs/ssh.nix
  ./programs/zsh/oh-my-zsh.nix
  ./programs/zsh/zsh.nix
  ./programs/zsh/zsh-autosuggestions.nix
  ./programs/zsh/zsh-syntax-highlighting.nix
  ./rename.nix
  ./security/acme.nix
  ./security/chromium-suid-sandbox.nix
  ./security/google_oslogin.nix
  ./security/oath.nix
  ./security/pam.nix
  ./security/pam_usb.nix
  ./security/pam_mount.nix
  ./security/polkit.nix
  ./security/rtkit.nix
  ./security/wrappers/default.nix
  ./security/sudo.nix
  ./services/cluster/kubernetes/addons/dns.nix
  ./services/cluster/kubernetes/addon-manager.nix
  ./services/cluster/kubernetes/apiserver.nix
  ./services/cluster/kubernetes/controller-manager.nix
  ./services/cluster/kubernetes/default.nix
  ./services/cluster/kubernetes/flannel.nix
  ./services/cluster/kubernetes/kubelet.nix
  ./services/cluster/kubernetes/pki.nix
  ./services/cluster/kubernetes/proxy.nix
  ./services/cluster/kubernetes/scheduler.nix
  ./services/databases/mysql.nix
  ./services/desktops/accountsservice.nix
  ./services/desktops/bamf.nix
  ./services/desktops/dleyna-renderer.nix
  ./services/desktops/dleyna-server.nix
  ./services/desktops/pantheon/contractor.nix
  ./services/desktops/pantheon/files.nix
  ./services/desktops/flatpak.nix
  ./services/desktops/geoclue2.nix
  ./services/desktops/gsignond.nix
  ./services/desktops/gnome3/at-spi2-core.nix
  ./services/desktops/gnome3/evolution-data-server.nix
  ./services/desktops/gnome3/file-roller.nix
  ./services/desktops/gnome3/gnome-disks.nix
  ./services/desktops/gnome3/gnome-documents.nix
  ./services/desktops/gnome3/gnome-keyring.nix
  ./services/desktops/gnome3/gnome-online-accounts.nix
  ./services/desktops/gnome3/gnome-remote-desktop.nix
  ./services/desktops/gnome3/gnome-online-miners.nix
  ./services/desktops/gnome3/gnome-terminal-server.nix
  ./services/desktops/gnome3/gnome-user-share.nix
  ./services/desktops/gnome3/gvfs.nix
  ./services/desktops/gnome3/rygel.nix
  ./services/desktops/gnome3/seahorse.nix
  ./services/desktops/gnome3/sushi.nix
  ./services/desktops/gnome3/tracker.nix
  ./services/desktops/gnome3/tracker-miners.nix
  ./services/desktops/telepathy.nix
  ./services/desktops/tumbler.nix
  ./services/desktops/zeitgeist.nix
  ./services/hardware/bluetooth.nix
  ./services/hardware/bolt.nix
  ./services/hardware/udev.nix
  ./services/hardware/udisks2.nix
  ./services/hardware/upower.nix
  ./services/logging/rsyslogd.nix
  ./services/logging/syslog-ng.nix
  ./services/mail/postgrey.nix
  ./services/misc/etcd.nix
  ./services/misc/nix-daemon.nix
  ./services/misc/nixos-manual.nix
  ./services/misc/packagekit.nix
  ./services/misc/sssd.nix
  ./services/network-filesystems/samba.nix
  ./services/networking/avahi-daemon.nix
  ./services/networking/bind.nix
  ./services/networking/ddclient.nix
  ./services/networking/dhcpcd.nix
  ./services/networking/dhcpd.nix
  ./services/networking/dnsmasq.nix
  ./services/networking/firewall.nix
  ./services/networking/flannel.nix
  ./services/networking/iodine.nix
  ./services/networking/mstpd.nix
  ./services/networking/networkmanager.nix
  ./services/networking/racoon.nix
  ./services/networking/ssh/sshd.nix
  ./services/networking/unbound.nix
  ./services/networking/wpa_supplicant.nix
  ./services/printing/cupsd.nix
  ./services/security/certmgr.nix
  ./services/security/cfssl.nix
  ./services/security/fprintd.nix
  ./services/system/dbus.nix
  ./services/system/nscd.nix
  ./services/ttys/agetty.nix
  ./services/web-apps/matomo.nix
  ./services/web-servers/nginx/default.nix
  ./services/x11/colord.nix
  ./services/x11/hardware/libinput.nix
  ./services/x11/gdk-pixbuf.nix
  ./services/x11/xserver.nix
  ./system/activation/activation-script.nix
  ./system/activation/top-level.nix
  ./system/boot/grow-partition.nix
  ./system/boot/kernel.nix
  ./system/boot/loader/efi.nix
  ./system/boot/loader/grub/grub.nix
  ./system/boot/loader/loader.nix
  ./system/boot/modprobe.nix
  ./system/boot/resolved.nix
  ./system/boot/stage-1.nix
  ./system/boot/stage-2.nix
  ./system/boot/systemd.nix
  ./system/etc/etc.nix
  ./tasks/filesystems.nix
  ./tasks/kbd.nix
  ./tasks/network-interfaces.nix
  ./virtualisation/containers.nix
  ./virtualisation/docker.nix
  ./virtualisation/lxcfs.nix
  ./virtualisation/openvswitch.nix
  ./virtualisation/virtualbox-guest.nix
  ./virtualisation/virtualbox-host.nix
  ./virtualisation/vmware-guest.nix
]
```
Evaluation time for this (trivial) `configuration.nix` went down from ~1.9 to ~0.9 seconds:
```bash
$ time nix-instantiate ../lib/eval-config.nix --arg system 'builtins.currentSystem' --arg modules '[ ./configuration.nix ]' --arg baseModules 'import ./original-module-list.nix' -A config.system.build.toplevel
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/7zxpkl6ayw45bf3xf6l3cd5pxzb7zg6q-nixos-system-nixos-19.03.git.42bf842.drv
1.59s user 0.17s system 94% cpu 1.854 total
$ time nix-instantiate ../lib/eval-config.nix --arg system 'builtins.currentSystem' --arg modules '[ ./configuration.nix ]' --arg baseModules 'import ./module-list.nix' -A config.system.build.toplevel
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/2sylcv6g034jw4r36qywbnpxq7zkf0f3-nixos-system-nixos-19.03.git.42bf842.drv
0.69s user 0.10s system 90% cpu 0.868 total
```
Todo: Repeat for real `configuration.nix`s
