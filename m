From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: enabling both gnome3 and plasma fails building hwdb due to duplicate library scan
Date: Tue, 21 Mar 2017 16:32:34 +0000
Message-ID: <24174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24174
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ nixos-rebuild build -I nixpkgs=../nixpkgs/
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/7fbmj87vm9cfnyjfb7dq3hl59kma3k0h-hwdb.bin.drv
  /nix/store/l71bcld43igklnzjnda3rw5slvwfcsrd-etc.drv
  /nix/store/m5pg4c24rhmpjmj65f8nyhz56ki6v42n-nixos-system-ronny-rh-work-nix-17.09.git.f44b59f.drv
building path(s) ‘/nix/store/z1csa2m0kjnzv8p5831g7shaz8nangp6-hwdb.bin’
Adding hwdb files for package /nix/store/4mhj2swvnacffi9zyj54gd5ig343jwga-systemd-232
Adding hwdb files for package /nix/store/7p42kmrbi5awi9pgh4zq857zqvcjfj6a-gnome-settings-daemon-3.22.0
Adding hwdb files for package /nix/store/nl4hk5cpli75i04vxqdj953m0rh3zf0i-libmtp-1.1.11-bin
Adding hwdb files for package /nix/store/y3kqazcrpncav5njz10pgsplnp39m48r-media-player-info-22
Adding hwdb files for package /nix/store/7r3n0qpj67v0s74bcdxgcbcvnixjfamv-mdadm-3.3.4
Adding hwdb files for package /nix/store/x56kx94krjvzh4mz8cn5nqhamfg5vlja-lvm2-2.02.140
Adding hwdb files for package /nix/store/vdg47k8y5rz05lz9gw9vyz6cs8h3hf8j-libinput-1.5.1
Adding hwdb files for package /nix/store/25dykjldn88vzjkjnxg54c1h8264588h-colord-1.2.12
Adding hwdb files for package /nix/store/0kflga8qxz1qqi3q3s4rvsvghyp5p24f-ModemManager-1.6.2
Adding hwdb files for package /nix/store/n7q2anr7v2p7287xg5b8pwbknlik6avj-network-manager-1.4.4
Adding hwdb files for package /nix/store/yy4688awv3hm1i84csd5qsd5had50l97-NetworkManager-l2tp-gnome-1.4.4
Adding hwdb files for package /nix/store/jzj05kpnvlj6zjh1k76jc68dziw87j4h-NetworkManager-openconnect-gnome-1.2.4
Adding hwdb files for package /nix/store/20djpsjzyv5zf8dn57nwc19ynzqrm6s0-NetworkManager-openvpn-gnome-1.2.8
Adding hwdb files for package /nix/store/gjgmr7mxdpkcim6csxwd7pij61f4452a-NetworkManager-pptp-gnome-1.2.4
Adding hwdb files for package /nix/store/q4k76dxqwwnlnbqgh341jksd186xg6wp-NetworkManager-vpnc-gnome-1.2.4
Adding hwdb files for package /nix/store/m9can7rkhhhwhrd7957qgv0sy8lbhs3w-wpa_supplicant-2.6
Adding hwdb files for package /nix/store/20djpsjzyv5zf8dn57nwc19ynzqrm6s0-NetworkManager-openvpn-gnome-1.2.8
Adding hwdb files for package /nix/store/q4k76dxqwwnlnbqgh341jksd186xg6wp-NetworkManager-vpnc-gnome-1.2.4
Adding hwdb files for package /nix/store/r76fx15k85nzqf1sl4gi0kmihv2xffr2-upower-0.99.4
Adding hwdb files for package /nix/store/1my6vzqrdzbjxk3pqhgrjhliv9i8acyr-udisks-2.1.6
Adding hwdb files for package /nix/store/l0pgnpz36hb1bj1mq668367d9r1if3jb-extra-udev-rules
Adding hwdb files for package /nix/store/98vf8rmswx9scnpi1k0v065l7aql2dyc-extra-hwdb-file
Adding hwdb files for package /nix/store/3615gp0q9rz8g0ginmbq56m8fffy94zw-bluez-5.43
Adding hwdb files for package /nix/store/nl4hk5cpli75i04vxqdj953m0rh3zf0i-libmtp-1.1.11-bin
ln: failed to create symbolic link 'etc/udev/hwdb.d/69-libmtp.hwdb': File exists
builder for ‘/nix/store/7fbmj87vm9cfnyjfb7dq3hl59kma3k0h-hwdb.bin.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/l71bcld43igklnzjnda3rw5slvwfcsrd-etc.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/m5pg4c24rhmpjmj65f8nyhz56ki6v42n-nixos-system-ronny-rh-work-nix-17.09.git.f44b59f.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/m5pg4c24rhmpjmj65f8nyhz56ki6v42n-nixos-system-ronny-rh-work-nix-17.09.git.f44b59f.drv’ failed
```
`/nix/store/nl4hk5cpli75i04vxqdj953m0rh3zf0i-libmtp-1.1.11-bin` is in there twice

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24174
