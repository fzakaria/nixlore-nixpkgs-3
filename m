From: "jbarthelmes" <jbarthelmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager depends on GNOME wallpapers
Date: Mon, 25 Sep 2017 08:40:07 +0000
Message-ID: <29766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29766
X-GitHub-Login: jbarthelmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

NetworkManager pulls in GNOME desktop backgrounds as a transitive dependency via the GNOME applet via the VPN plugins. The VPN plugins are built with `withGnome` by default. I use plasma5, which ships with its own NM applet. Building the -gnome versions of the VPN plugins is just weird.

### Steps to reproduce
1. `networking.networkmanager.enable = true;`
2. `nixos-rebuild switch`
3.
```
# nix-env -qa --out-path gnome-backgrounds
gnome-backgrounds-3.24.0  /nix/store/5kgxddmj7sf5lf1ax44myhs8vaxj1bcv-gnome-backgrounds-3.24.0
```
4.
```
# nix-store -q --referrers-closure /nix/store/5kgxddmj7sf5lf1ax44myhs8vaxj1bcv-gnome-backgrounds-3.24.0
/nix/store/5kgxddmj7sf5lf1ax44myhs8vaxj1bcv-gnome-backgrounds-3.24.0
/nix/store/g5mckqqinkc3icszmssbv44n2xxzdxma-gsettings-desktop-schemas-3.24.0
/nix/store/7rvr2rzpwqxa12jbbv7jdmnwmkl0v7rz-network-manager-applet-1.4.6
/nix/store/1qd55958w7g7ix2fvdk6922nab6ghyvk-NetworkManager-fortisslvpn-gnome-1.2.4
/nix/store/35gcijhd0g3gvy9a93dal2n8wffsq4wp-NetworkManager-pptp-gnome-1.2.4
/nix/store/d4k20fv0znc0ik2rbli533yq91apjxdz-NetworkManager-l2tp-gnome-1.2.4
/nix/store/fbpk1m9mkk177kjr7kf0h3fjby1hd70s-NetworkManager-iodine-gnome-1.2.0
/nix/store/hvn19q4fz2llga7rk40wawmzhbfpam6w-NetworkManager-openvpn-gnome-1.2.8
/nix/store/rkfm8sh04hvrrp0ss1mairm1g03qpspl-NetworkManager-vpnc-gnome-1.2.4
/nix/store/3gnarj93bk7xr7glxdkyc4gxbrz3y9nd-system-path
/nix/store/4x8cz29cwlj1hxyb5443h2rkmgsk1yqp-unit-polkit.service
/nix/store/b5gk91cicxqw4qff09pr2igh3xrsqnvs-dbus-1
/nix/store/50ngv6mx65dfcfyvc1kskf0yh2knv370-unit-dbus.service
/nix/store/kwxhar3g32ixxh8p1rdnimdzrbar52rb-user-units
/nix/store/xx4r2qfvsxlz7m376bzsv9y6nm76997r-NetworkManager-strongswan-1.4.1
/nix/store/rsnigpgj3ghk6ackqijrr1x4q3h8dq08-unit-systemd-fsck-.service
/nix/store/yjhr9fx7ajfj66w6ihjdh5r4jj4ij5ya-unit-systemd-udevd.service
/nix/store/zsxbdm0bv9ml6v7vfbz1h4zi99qn7i7p-system-units
/nix/store/g0a41gr6hv4qq9p9nzl5i6r5gcxfp1q0-etc
/nix/store/7iwjxxwvv9wkf025v0yypg4nm1h2ndb3-nixos-system-nerull-18.03pre116347.272c0bf88c
```

## Technical details

* System: 18.03pre116347.272c0bf88c (Impala)
* Nix version: 1.11.15
* Nixpkgs version: 18.03pre116347.272c0bf88c
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29766
