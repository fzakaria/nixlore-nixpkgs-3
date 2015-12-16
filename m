From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kill old NixOS jobs module hierarchy
Date: Wed, 16 Dec 2015 09:29:37 +0000
Message-ID: <11745.c165045566@nixpkgs.nixlore.dev>
In-Reply-To: <11745@nixpkgs.nixlore.dev>
References: <11745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11745#issuecomment-165045566
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scope:

```
nixos/modules/installer/cd-dvd/system-tarball-fuloong2f.nix:  jobs.openssh.startOn = lib.mkOverride 50 "";
nixos/modules/installer/cd-dvd/system-tarball-pc.nix:  jobs.openssh.startOn = lib.mkOverride 50 "";
nixos/modules/installer/cd-dvd/system-tarball-sheevaplug.nix:  jobs.openssh.startOn = lib.mkOverride 50 "";
nixos/modules/profiles/installation-device.nix:    jobs.wpa_supplicant.startOn = mkOverride 50 "";
nixos/modules/services/audio/fuppes.nix:    jobs.fuppesd = {
nixos/modules/services/databases/4store-endpoint.nix:    jobs.fourStoreEndpoint = {
nixos/modules/services/databases/4store.nix:    jobs.fourStore = {
nixos/modules/services/databases/virtuoso.nix:    jobs.virtuoso = {
nixos/modules/services/games/ghost-one.nix:    jobs.ghostOne = {
nixos/modules/services/hardware/pommed.nix:    jobs.pommed = { name = "pommed";
nixos/modules/services/hardware/acpid.nix:    jobs.acpid =
nixos/modules/services/logging/klogd.nix:    jobs.klogd =
nixos/modules/services/mail/freepops.nix:    jobs.freepopsd = {
nixos/modules/services/mail/spamassassin.nix:    jobs.spamd = {
nixos/modules/services/misc/dictd.nix:    jobs.dictd =
nixos/modules/services/misc/felix.nix:    jobs.felix =
nixos/modules/services/misc/folding-at-home.nix:    jobs.foldingAtHome =
nixos/modules/services/misc/svnserve.nix:    jobs.svnserve = {
nixos/modules/services/monitoring/monit.nix:    jobs.monit = {
nixos/modules/services/monitoring/ups.nix:    jobs.upsmon = {
nixos/modules/services/monitoring/ups.nix:    jobs.upsd = {
nixos/modules/services/monitoring/ups.nix:    jobs.upsdrv = {
nixos/modules/services/network-filesystems/openafs-client/default.nix:    jobs.openafsClient =
nixos/modules/services/network-filesystems/drbd.nix:    jobs.drbd_up =
nixos/modules/services/network-filesystems/drbd.nix:    jobs.drbd_down =
nixos/modules/services/networking/ircd-hybrid/default.nix:    jobs.ircd_hybrid =
nixos/modules/services/networking/ssh/lshd.nix:    jobs.lshd =
nixos/modules/services/networking/amuled.nix:    jobs.amuled =
nixos/modules/services/networking/avahi-daemon.nix:    jobs.avahi_daemon =
nixos/modules/services/networking/ejabberd.nix:    jobs.ejabberd =
nixos/modules/services/networking/ifplugd.nix:    jobs.ifplugd =
nixos/modules/services/networking/openfire.nix:    jobs.openfire =
nixos/modules/services/networking/prayer.nix:    jobs.prayer =
nixos/modules/services/networking/wicd.nix:    jobs.wicd =
nixos/modules/services/networking/xinetd.nix:    jobs.xinetd =
nixos/modules/services/networking/git-daemon.nix:    jobs.gitDaemon = {
nixos/modules/services/networking/gvpe.nix:    jobs.gvpe = {
nixos/modules/services/networking/radicale.nix:    jobs.radicale = {
nixos/modules/services/networking/tcpcrypt.nix:    jobs.tcpcrypt = {
nixos/modules/services/networking/wpa_supplicant.nix:    jobs.wpa_supplicant =
nixos/modules/services/networking/softether.nix:      jobs.softether = {
nixos/modules/services/networking/bind.nix:    jobs.bind =
nixos/modules/services/networking/oidentd.nix:    jobs.oidentd =
nixos/modules/services/scheduling/atd.nix:    jobs.atd =
nixos/modules/services/scheduling/fcron.nix:    jobs.fcron =
nixos/modules/services/system/kerberos.nix:    jobs.kdc =
nixos/modules/services/system/kerberos.nix:    jobs.kpasswdd =
nixos/modules/services/system/uptimed.nix:    jobs.uptimed =
nixos/modules/services/web-servers/jboss/default.nix:    jobs.jboss =
nixos/modules/services/web-servers/tomcat.nix:    jobs.tomcat =
nixos/modules/services/x11/xfs.nix:    jobs.xfs =
nixos/modules/tasks/filesystems/btrfs.nix:    jobs.udev.postStart =
nixos/modules/virtualisation/libvirtd.nix:    jobs."libvirt-guests" =
```
