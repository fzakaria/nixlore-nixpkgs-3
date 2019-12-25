From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild --switch` too slow, tracking issue
Date: Wed, 25 Dec 2019 14:02:14 +0000
Message-ID: <57477.c568902915@nixpkgs.nixlore.dev>
In-Reply-To: <57477@nixpkgs.nixlore.dev>
References: <57477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57477#issuecomment-568902915
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil I was dissecting your config, here is what I found:
- home-manager modules increase instantiate time, x2 for `orakel` machine. I've had 5 sec instantiate time, but when I removed all home-manager usages (home configs), time dropped to 2.5-3 sec.
- some packages (!!) increase instantiate time. `pkgs.beets`, `pkgs.mpd`, `pkgs.youtube-dl`. After removing those instantiate time dropped to 2.3s.
- minimal system instantiates in 1.5s for me
- I've also went ahead and removed ~790 modules from `module-list.nix`, removed as many as possible for `orakel` to instantiate. Instantiate time dropped to 1.6s for `orakel`, and to 1.2s for minimal config.
- with home-manager left as is and ~790 modules  removed, instantiate time dropped to 4.1s for `orakel`.

So far my conclusions are:
- big number of modules in `module-list.nix` affects instantiate time, but not _that_ much
- big problems are attrset options which have lots of attrnames: `services.*` and `systemd.*`. Zipping those for every module takes time. Perhaps if we split those into more hierarchical structure (balanced tree), we can have a speedup.
- home-manager config is best to run separately
- there must be a way to measure nixos instantiation without measuring overhead of `pkgs` evaluation. While `pkgs` attrset is fast because of laziness, it's attrvalues may not be that fast.

  Minimal set of modules for `orakel`
```
[
  ./config/fonts/fontconfig.nix
  ./config/fonts/fontconfig-penultimate.nix
  ./config/fonts/fontdir.nix
  ./config/fonts/fonts.nix
  ./config/fonts/ghostscript.nix
  ./config/xdg/autostart.nix
  ./config/xdg/icons.nix
  ./config/xdg/menus.nix
  ./config/xdg/mime.nix
  ./config/xdg/portal.nix
  ./config/appstream.nix
  ./config/xdg/sounds.nix
  ./config/i18n.nix
  ./config/krb5/default.nix
  ./config/locale.nix
  ./config/pulseaudio.nix
  ./config/qt5.nix
  ./config/resolvconf.nix
  ./config/vte.nix
  ./hardware/all-firmware.nix
  ./hardware/ckb-next.nix
  ./hardware/device-tree.nix
  ./hardware/ksm.nix
  ./hardware/printers.nix
  ./hardware/steam-hardware.nix
  ./i18n/input-method/default.nix
  ./i18n/input-method/fcitx.nix
  ./i18n/input-method/ibus.nix
  ./i18n/input-method/nabi.nix
  ./i18n/input-method/uim.nix
  ./misc/documentation.nix
  ./misc/label.nix
  ./misc/passthru.nix
  ./programs/chromium.nix
  ./programs/dconf.nix
  ./programs/evince.nix
  ./programs/file-roller.nix
  ./programs/fuse.nix
  ./programs/gnome-disks.nix
  ./programs/gnome-documents.nix
  ./programs/gnome-terminal.nix
  ./programs/nm-applet.nix
  ./programs/seahorse.nix
  ./programs/system-config-printer.nix
  ./programs/zsh/oh-my-zsh.nix
  ./programs/zsh/zsh.nix
  ./programs/zsh/zsh-autoenv.nix
  ./programs/zsh/zsh-autosuggestions.nix
  ./programs/zsh/zsh-syntax-highlighting.nix
  ./rename.nix
  ./security/acme.nix
  ./security/apparmor.nix
  ./security/audit.nix
  ./security/chromium-suid-sandbox.nix
  ./security/dhparams.nix
  ./security/google_oslogin.nix
  ./security/misc.nix
  ./security/oath.nix
  ./security/polkit.nix
  ./security/rtkit.nix
  ./security/sudo.nix
  ./services/audio/alsa.nix
  ./services/audio/mpd.nix
  ./services/backup/rsnapshot.nix
  ./services/backup/znapzend.nix
  ./services/desktops/accountsservice.nix
  ./services/desktops/bamf.nix
  ./services/desktops/dleyna-renderer.nix
  ./services/desktops/dleyna-server.nix
  ./services/desktops/pantheon/contractor.nix
  ./services/desktops/pantheon/files.nix
  ./services/desktops/geoclue2.nix
  ./services/desktops/gsignond.nix
  ./services/desktops/gvfs.nix
  ./services/desktops/gnome3/at-spi2-core.nix
  ./services/desktops/gnome3/chrome-gnome-shell.nix
  ./services/desktops/gnome3/evolution-data-server.nix
  ./services/desktops/gnome3/glib-networking.nix
  ./services/desktops/gnome3/gnome-initial-setup.nix
  ./services/desktops/gnome3/gnome-keyring.nix
  ./services/desktops/gnome3/gnome-online-accounts.nix
  ./services/desktops/gnome3/gnome-online-miners.nix
  ./services/desktops/gnome3/gnome-remote-desktop.nix
  ./services/desktops/gnome3/gnome-settings-daemon.nix
  ./services/desktops/gnome3/gnome-user-share.nix
  ./services/desktops/gnome3/rygel.nix
  ./services/desktops/gnome3/sushi.nix
  ./services/desktops/gnome3/tracker.nix
  ./services/desktops/gnome3/tracker-miners.nix
  ./services/desktops/system-config-printer.nix
  ./services/desktops/telepathy.nix
  ./services/desktops/tumbler.nix
  ./services/desktops/zeitgeist.nix
  ./services/hardware/acpid.nix
  ./services/hardware/actkbd.nix
  ./services/hardware/bluetooth.nix
  ./services/hardware/bolt.nix
  ./services/hardware/brltty.nix
  ./services/hardware/fancontrol.nix
  ./services/hardware/freefall.nix
  ./services/hardware/fwupd.nix
  ./services/hardware/illum.nix
  ./services/hardware/interception-tools.nix
  ./services/hardware/irqbalance.nix
  ./services/hardware/lcd.nix
  ./services/hardware/lirc.nix
  ./services/hardware/nvidia-optimus.nix
  ./services/hardware/pcscd.nix
  ./services/hardware/pommed.nix
  ./services/hardware/ratbagd.nix
  ./services/hardware/sane.nix
  ./services/hardware/sane_extra_backends/brscan4.nix
  ./services/hardware/sane_extra_backends/dsseries.nix
  ./services/hardware/tcsd.nix
  ./services/hardware/tlp.nix
  ./services/hardware/thinkfan.nix
  ./services/hardware/throttled.nix
  ./services/hardware/trezord.nix
  ./services/hardware/triggerhappy.nix
  ./services/hardware/u2f.nix
  ./services/hardware/udev.nix
  ./services/hardware/udisks2.nix
  ./services/hardware/upower.nix
  ./services/hardware/usbmuxd.nix
  ./services/logging/rsyslogd.nix
  ./services/logging/syslog-ng.nix
  ./services/logging/syslogd.nix
  ./services/mail/clamsmtp.nix
  ./services/mail/dovecot.nix
  ./services/mail/mail.nix
  ./services/mail/opendkim.nix
  ./services/mail/pfix-srsd.nix
  ./services/mail/postfix.nix
  ./services/mail/postgrey.nix
  ./services/mail/rspamd.nix
  ./services/misc/nix-optimise.nix
  ./services/misc/packagekit.nix
  ./services/misc/tautulli.nix
  ./services/misc/sssd.nix
  ./services/misc/taskserver
  ./services/monitoring/monit.nix
  ./services/monitoring/vnstat.nix
  ./services/network-filesystems/ipfs.nix
  ./services/network-filesystems/samba.nix
  ./services/networking/avahi-daemon.nix
  ./services/networking/ddclient.nix
  ./services/networking/dhcpd.nix
  ./services/networking/iodine.nix
  ./services/networking/iwd.nix
  ./services/networking/kresd.nix
  ./services/networking/nat.nix
  ./services/networking/networkmanager.nix
  ./services/networking/openvpn.nix
  ./services/networking/racoon.nix
  ./services/networking/radicale.nix
  ./services/networking/znc/default.nix
  ./services/printing/cupsd.nix
  ./services/scheduling/cron.nix
  ./services/security/clamav.nix
  ./services/system/localtime.nix
  ./services/torrent/deluge.nix
  ./services/torrent/transmission.nix
  ./services/ttys/agetty.nix
  ./services/web-servers/nginx/default.nix
  ./services/x11/colord.nix
  ./services/x11/hardware/libinput.nix
  ./services/x11/hardware/multitouch.nix
  ./services/x11/hardware/synaptics.nix
  ./services/x11/hardware/wacom.nix
  ./services/x11/gdk-pixbuf.nix
  ./system/boot/binfmt.nix
  ./system/boot/grow-partition.nix
  ./system/boot/timesyncd.nix
  ./system/boot/tmp.nix
  ./tasks/filesystems/zfs.nix
  ./tasks/scsi-link-power-management.nix
  ./virtualisation/container-config.nix
  ./virtualisation/docker.nix
  ./virtualisation/lxc.nix
  ./virtualisation/lxcfs.nix
  ./virtualisation/lxd.nix
  ./virtualisation/openvswitch.nix
  ./virtualisation/vmware-guest.nix

  ./config/fonts/fonts.nix
  ./config/ldap.nix
  ./config/networking.nix
  ./config/nsswitch.nix
  ./config/power-management.nix
  ./config/shells-environment.nix
  ./config/swap.nix
  ./config/sysctl.nix
  ./config/system-environment.nix
  ./config/system-path.nix
  ./config/users-groups.nix
  ./hardware/opengl.nix
  ./misc/assertions.nix
  ./misc/extra-arguments.nix
  ./misc/ids.nix
  ./misc/lib.nix
  ./misc/meta.nix
  ./misc/nixpkgs.nix
  ./misc/version.nix
  ./programs/bash/bash.nix
  ./programs/environment.nix
  ./programs/shadow.nix
  ./programs/ssh.nix
  ./security/pam.nix
  ./security/pam_mount.nix
  ./security/pam_usb.nix
  ./security/wrappers/default.nix
  ./services/hardware/udev.nix
  ./services/misc/nix-daemon.nix
  ./services/networking/bind.nix
  ./services/networking/dhcpcd.nix
  ./services/networking/dnsmasq.nix
  ./services/networking/firewall.nix
  ./services/networking/mstpd.nix
  ./services/networking/ssh/sshd.nix
  ./services/networking/wpa_supplicant.nix
  ./services/security/fprintd.nix
  ./services/system/dbus.nix
  ./services/system/nscd.nix
  ./services/x11/xserver.nix
  ./system/activation/activation-script.nix
  ./system/activation/top-level.nix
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
  ./tasks/cpu-freq.nix
  ./tasks/filesystems.nix
  ./tasks/network-interfaces.nix
  ./virtualisation/containers.nix
]
```
