From: "roxma" <roxma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fails to install nixos, cannot open `/nix/store/sm50zmhh42piya38afcq1cqq19mmdr10-xorg-server-1.18.4/share/X11/xkb/compiled/kdecache-root': Permission denied at /nix/store/9g4wc31j7a2xp22xpgwr0qssfxahxdzl-builder.pl line 58
Date: Sat, 03 Dec 2016 01:50:12 +0000
Message-ID: <20878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20878
X-GitHub-Login: roxma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
[root@nixos:~]# nixos-rebuild switch
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/00avf15va3j7hm0iia8d2wqwdnr7jlk9-unit-network-manager.service.drv
  /nix/store/05nsrwa9cyrv66b7bmkp02randqk8nr0-unit-mdmon-.service.drv
  /nix/store/0dhgdqc4yg0p2lq0s7h3l872v50l2vh1-unit-udisks2.service.drv
  /nix/store/3kw0qzd1fpcq0nr5glkgfzyp7d3n3yi0-unit-script.drv
  /nix/store/0l9zcphc0rcx2v35ixz8if266i7fl0zj-unit-post-resume.service.drv
  /nix/store/9kv9hgq30mdm76d7xq9p84kdjl12z015-system-path.drv
  /nix/store/0r1j094ivcfyl34xbdz2h0sgd5b2fxdm-dbus-conf.drv
  /nix/store/14zgr3zm04368qwj928i3vmgxjl971mj-unit-mdadm-grow-continue-.service.drv
  /nix/store/1r64gz0yapy468q6z3w9jzg5n0l33mvx-unit-systemd-rfkill-.service.drv
  /nix/store/25qg72rbvqg03ippyx9snbd6s0ahysd3-unit-systemd-backlight-.service.drv
  /nix/store/27sm2c2mfmh2d2c1sc7lcr9gjpgmrbyq-unit-systemd-remount-fs.service.drv
  /nix/store/8m553q4as7gmjcg004c7kb74hs0sf4aa-xsession.drv
  /nix/store/2b0j5z38pjwqd2rrl9arddxijxhm1g36-desktops.drv
  /nix/store/2sii4924jggi6rxw0d6v3qyq3b8x1jn8-unit-systemd-user-sessions.service.drv
  /nix/store/3lg4f31mm0rq0vfjap78y8zqs2vlfmlj-unit-dbus.service.drv
  /nix/store/4qll0dbk3pffy1flgznrv185drjqsx3x-unit-sshd-keygen.service.drv
  /nix/store/4zgi27f6a9qshi2rsx4rsr1dw3qmyxza-unit-getty-.service.drv
  /nix/store/zk01bzbvy92s51rnf25zg2digda4k9fb-xserver.conf.drv
  /nix/store/5i8i15w29jc5jv11dnbcx40bqbsqy5fa-kdmrc.drv
  /nix/store/61if51l959dxf4gjj73239cmphbzflyf-unit-systemd-udevd.service.drv
  /nix/store/64sw0628jjws075c2dli54l21dghh2x0-unit-nscd.service.drv
  /nix/store/7vz78fqbfzc0xbnymy5v2ilkwng5qrdw-unit-update-locatedb.service.drv
  /nix/store/80jch02ay6ipigvgbnk44a9akxncm8lh-unit-ssh-agent.service.drv
  /nix/store/pz72k6wwgpsir4kgy2p4wj0p3szmjjr2-unit-dbus.service.drv
  /nix/store/g6n1qpkbqqx9c7ll0ynwh4rd4q1pmhfi-user-units.drv
  /nix/store/82bqhqmjzmfhi71vfciin9a9rr43kxg9-unit-cpufreq.service.drv
  /nix/store/8nmncrnhkdl4gpas3jbj2zcx4wh29wl4-unit-mdadm-shutdown.service.drv
  /nix/store/8pf7nryk2n2c2mjmj72r6h7aaay4x9k3-unit-serial-getty-.service.drv
  /nix/store/99c585gpgvkffmj42r48mfrbhvnqsvm0-unit-save-hwclock.service.drv
  /nix/store/j83rl4rh1pszk4z1zwmpdrf14ajkggxf-unit-script.drv
  /nix/store/9qa9ab2d3ww09lxjap4vavm4c21xjwxj-unit-display-manager.service.drv
  /nix/store/ar5w70ga4zb6xs1hn64s2r6yrk0ly22a-unit-systemd-vconsole-setup.service.drv
  /nix/store/aw6x459q96xwkq0lvwsc5cfk0r9f7gdq-unit-audit.service.drv
  /nix/store/b36v1wlsarmy805xnqm3wjac0d06yjq8-unit-ntpd.service.drv
  /nix/store/blpbjrwi7r0nzgslwdgg1div98rsx4y5-unit-virtualbox.service.drv
  /nix/store/ckfxb7qvyymiv063ynaqg8wsgbm7whiv-unit-user-.service.drv
  /nix/store/dg44s7n02189ihjnbnrimxchg7bz0wb6-unit-systemd-random-seed.service.drv
  /nix/store/dpvja10s1md8irp1bbw2n5izdb8m3adm-unit-network-local-commands.service.drv
  /nix/store/f2iip9h2586kn6hfspqmxzgmjrrq8hc9-unit-systemd-journald.service.drv
  /nix/store/fdk3j7x3qbfqhghbr60r5x0lbs7qvp25-unit-cron.service.drv
  /nix/store/ga210q1hi4ign68m1vyg46gjnba0j6vp-unit-rngd.service.drv
  /nix/store/gp9p4586l3srv71y1yp2f5z119pf1sg7-unit-polkit.service.drv
  /nix/store/h0sw93ccg7pxhaznb4ikjm4g350ja916-unit-nix-optimise.service.drv
  /nix/store/hxc03jfw9ykliypmpps8gnsxfgvr7p1p-unit-prepare-kexec.service.drv
  /nix/store/hyiz9xqc843zswjampqxiixz7chxkia7-unit-pre-sleep.service.drv
  /nix/store/i1x3km8qyvjsd9rizh9gi3sdni46qway-unit-sshd.service.drv
  /nix/store/j5zx1ypxr7rc8sa9y23vv5jx3j735rci-unit-alsa-store.service.drv
  /nix/store/j720sikark66ycqxsxi35m5y46av1f68-unit-systemd-logind.service.drv
  /nix/store/jnb1hy2lf405h0qb29i7kccgjl2vzsia-unit-container-getty-.service.drv
  /nix/store/kx9szxdqswy6xd2zjjpjb30xdpjmbaww-unit-systemd-sysctl.service.drv
  /nix/store/lwrq3lv46dsdy234fg92mg7nsia833l6-unit-upower.service.drv
  /nix/store/mmimc9r0g0zw4x18d2bh7qv1gbfa45xj-unit-nixos-upgrade.service.drv
  /nix/store/pfc6wn3blzpq53jksvzkj3rcjvymf1qp-unit-network-setup.service.drv
  /nix/store/ajjcas1h7k818hq1sfv6cg71qkbm020d-unit-script.drv
  /nix/store/xhjcks9i6gy9idswp113cij94rrgpzk3-unit-container-.service.drv
  /nix/store/xqrj4d1ayw3q4dmaa6s852q8zx3y80gb-unit-systemd-modules-load.service.drv
  /nix/store/y0mhzwyfx0nnfxjyas9k0km6ca6d6isi-unit-systemd-update-utmp.service.drv
  /nix/store/yb5y4qbs5940ibp3kq0ravpyvnh2iicd-unit-nix-gc.service.drv
  /nix/store/yhdnxisd0syfg4356dg6fcnx55n70057-unit-systemd-binfmt.service.drv
  /nix/store/ysbxzndavgb8wmq21hxynpaxg10wv14l-unit-nix-daemon.service.drv
  /nix/store/ysnschl4i0w7bwkjafyhd9r71l7z0cwp-unit-systemd-journal-flush.service.drv
  /nix/store/z147sz4ww3f7kfag79jx3zfcr1d7mfv8-unit-firewall.service.drv
  /nix/store/gfdkxy0yf8va4q04mv6mfzny07ific0w-system-units.drv
  /nix/store/fm0vd0i7mysfvrwrpmw3s614x1pbhga9-etc.drv
  /nix/store/7yncngr87w9214wyli3lmw10q1zsabx0-nixos-system-nixos-17.03pre96298.b09435e.drv
building path(s) ‘/nix/store/0xwr492qq4klf8kmvbrqkzpdwiy52168-system-path’
collision between `/nix/store/4igzd32d1npl764lqx4k7m8y0x3h2x1r-phonon-backend-gstreamer-qt4-4.9.0/share/icons/hicolor/16x16/apps/phonon-gstreamer.png' and `/nix/store/7fa7xa69dbybs94h4s0pbizkw0kyghlf-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/16x16/apps/phonon-gstreamer.png'
collision between `/nix/store/4igzd32d1npl764lqx4k7m8y0x3h2x1r-phonon-backend-gstreamer-qt4-4.9.0/share/icons/hicolor/22x22/apps/phonon-gstreamer.png' and `/nix/store/7fa7xa69dbybs94h4s0pbizkw0kyghlf-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/22x22/apps/phonon-gstreamer.png'
collision between `/nix/store/4igzd32d1npl764lqx4k7m8y0x3h2x1r-phonon-backend-gstreamer-qt4-4.9.0/share/icons/hicolor/scalable/apps/phonon-gstreamer.svgz' and `/nix/store/7fa7xa69dbybs94h4s0pbizkw0kyghlf-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/scalable/apps/phonon-gstreamer.svgz'
collision between `/nix/store/4igzd32d1npl764lqx4k7m8y0x3h2x1r-phonon-backend-gstreamer-qt4-4.9.0/share/icons/hicolor/128x128/apps/phonon-gstreamer.png' and `/nix/store/7fa7xa69dbybs94h4s0pbizkw0kyghlf-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/128x128/apps/phonon-gstreamer.png'
collision between `/nix/store/4igzd32d1npl764lqx4k7m8y0x3h2x1r-phonon-backend-gstreamer-qt4-4.9.0/share/icons/hicolor/48x48/apps/phonon-gstreamer.png' and `/nix/store/7fa7xa69dbybs94h4s0pbizkw0kyghlf-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/48x48/apps/phonon-gstreamer.png'
collision between `/nix/store/4igzd32d1npl764lqx4k7m8y0x3h2x1r-phonon-backend-gstreamer-qt4-4.9.0/share/icons/hicolor/64x64/apps/phonon-gstreamer.png' and `/nix/store/7fa7xa69dbybs94h4s0pbizkw0kyghlf-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/64x64/apps/phonon-gstreamer.png'
collision between `/nix/store/cs4550rj3c976k233whmrn844w3wad98-mount.vboxsf/bin/mount.vboxsf' and `/nix/store/nl1lh91qvaadcvhp730jlyb7zn14whid-VirtualBox-GuestAdditions-5.1.8-4.4.34/bin/mount.vboxsf'
collision between `/nix/store/03rdfbyg3xl65ygv80m469f3gfbmyz66-kde-wallpapers-4.14.3/share/wallpapers/Autumn/contents/images/1600x1200.jpg' and `/nix/store/vw37618mmh108172nlv60219ma1gzvga-plasma-workspace-wallpapers-5.8.4/share/wallpapers/Autumn/contents/images/1600x1200.jpg'
collision between `/nix/store/03rdfbyg3xl65ygv80m469f3gfbmyz66-kde-wallpapers-4.14.3/share/wallpapers/Autumn/contents/images/1920x1080.jpg' and `/nix/store/vw37618mmh108172nlv60219ma1gzvga-plasma-workspace-wallpapers-5.8.4/share/wallpapers/Autumn/contents/images/1920x1080.jpg'
collision between `/nix/store/03rdfbyg3xl65ygv80m469f3gfbmyz66-kde-wallpapers-4.14.3/share/wallpapers/Autumn/contents/images/1920x1200.jpg' and `/nix/store/vw37618mmh108172nlv60219ma1gzvga-plasma-workspace-wallpapers-5.8.4/share/wallpapers/Autumn/contents/images/1920x1200.jpg'
collision between `/nix/store/03rdfbyg3xl65ygv80m469f3gfbmyz66-kde-wallpapers-4.14.3/share/wallpapers/Autumn/contents/images/1280x1024.jpg' and `/nix/store/vw37618mmh108172nlv60219ma1gzvga-plasma-workspace-wallpapers-5.8.4/share/wallpapers/Autumn/contents/images/1280x1024.jpg'
collision between `/nix/store/03rdfbyg3xl65ygv80m469f3gfbmyz66-kde-wallpapers-4.14.3/share/wallpapers/Autumn/metadata.desktop' and `/nix/store/vw37618mmh108172nlv60219ma1gzvga-plasma-workspace-wallpapers-5.8.4/share/wallpapers/Autumn/metadata.desktop'
collision between `/nix/store/d50cibb81mw35gy3dvbd7aa2wr76f97g-coreutils-8.25/share/man/man1/groups.1.gz' and `/nix/store/52a1zaj5bwwlg1zvrj6rynddrvidd18l-shadow-4.2.1-man/share/man/man1/groups.1.gz'
cannot open `/nix/store/sm50zmhh42piya38afcq1cqq19mmdr10-xorg-server-1.18.4/share/X11/xkb/compiled/kdecache-root': Permission denied at /nix/store/9g4wc31j7a2xp22xpgwr0qssfxahxdzl-builder.pl line 58.
builder for ‘/nix/store/9kv9hgq30mdm76d7xq9p84kdjl12z015-system-path.drv’ failed with exit code 13
cannot build derivation ‘/nix/store/7yncngr87w9214wyli3lmw10q1zsabx0-nixos-system-nixos-17.03pre96298.b09435e.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/7yncngr87w9214wyli3lmw10q1zsabx0-nixos-system-nixos-17.03pre96298.b09435e.drv’ failed

```
### Steps to reproduce

hardware-configuration.nix
```nix
[root@nixos:~]# cat /etc/nixos/hardware-configuration.nix 
# Do not modify this file!  It was generated by ‘nixos-generate-config’
# and may be overwritten by future invocations.  Please make changes
# to /etc/nixos/configuration.nix instead.
{ config, lib, pkgs, ... }:

{
  imports = [ ];

  # boot.initrd.availableKernelModules = [ "ata_piix" "ohci_pci" "ehci_pci" "ahci" "sd_mod" "sr_mod" ];
  boot.initrd.availableKernelModules = [ "ata_piix" "ohci_pci" "xhci_pci" "ehci_pci" "ahci" "usbhid" "usb_storage" "sd_mod" "sr_mod" ];
  boot.kernelModules = [ "kvm-intel" "wl" ];
  boot.extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];

  boot.loader.grub.device = "/dev/disk/by-id/usb-SanDisk_Ultra_Fit_4C530001031024108240-0:0"; # or "nodev" for efi only

  fileSystems."/" =
    { device = "/dev/disk/by-uuid/52657a59-b796-4b8d-bce6-b84f2e5d5fa2";
      fsType = "ext4";
    };

  swapDevices = [ ];

  nix.maxJobs = lib.mkDefault 4;
  virtualisation.virtualbox.guest.enable = true;
}

```
configuration.nix
```nix
[root@nixos:~]# cat /etc/nixos/configuration.nix 
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  nixpkgs.config.allowUnfree = true;

  # Use the GRUB 2 boot loader.
  boot.loader.grub.enable = true;
  boot.loader.grub.version = 2;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Shanghai";

  services.openssh.enable = true;
  services.cron.enable = true;

  # Enable the X11 windowing system.
  services.xserver.enable = true;
  services.xserver.autorun =  true;
  services.xserver.layout = "us";
  services.xserver.xkbOptions = "eurosign:e";

  # Enable the KDE Desktop Environment.
  services.xserver.displayManager.kdm.enable = true;
  services.xserver.desktopManager.kde5.enable = true;

  services.xserver.videoDrivers = [ "nvidia"  "ati_unfree" ];
  services.xserver.synaptics.enable = true;
  services.xserver.synaptics.twoFingerScroll = true;

  hardware.opengl.driSupport32Bit = true;

  # Select internationalisation properties.
  i18n = {
    consoleFont = "Lat2-Terminus16";
    consoleKeyMap = "us";
    defaultLocale = "en_US.UTF-8";
  };

  # system.stateVersion = "16.03";
}

```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
[root@nixos:~]# nixos-version
17.03.git.6fcef92 (Gorilla)
```
* Nix version: (run `nix-env --version`)
```
[root@nixos:~]# nix-env --version
nix-env (Nix) 1.11.4
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
[root@nixos:~]# nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03pre96298.b09435e"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20878
