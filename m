From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 19.09 upgrade may change network interface naming
Date: Sun, 13 Oct 2019 21:42:44 +0000
Message-ID: <71086.c541462581@nixpkgs.nixlore.dev>
In-Reply-To: <71086@nixpkgs.nixlore.dev>
References: <71086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71086#issuecomment-541462581
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notes on checking if interface name will change:

The persistent interface names are documented in [systemd.net-naming-scheme(7)](https://www.freedesktop.org/software/systemd/man/systemd.net-naming-scheme.html#). You can use `udevadm` to see the variables from which udev draws to set a "persistent" name:
```
$ NET_NAMING_SCHEME=v239 udevadm test-builtin net_id /sys/class/net/$IFACE
$ NET_NAMING_SCHEME=v243 udevadm test-builtin net_id /sys/class/net/$IFACE
```
`NET_NAMING_SCHEME` can be set to the version of the naming algorithm as listed in the manpage mentioned above. To see *how* udev draws from the variable, we have to check `/run/current-system/sw/lib/systemd/network/99-default.link`:
```
#  ...
[Match]
OriginalName=*

[Link]
NamePolicy=keep kernel database onboard slot path
MACAddressPolicy=persistent
```
The important setting here is `NamePolicy`: `onboard`, `slot`, and `path` correspond to the udev variables `ID_NET_NAME_ONBOARD`, `ID_NET_NAME_ONBOARD`, and `ID_NET_NAME_ONBOARD`, `ID_NET_NAME_SLOT`, `ID_NET_NAME_PATH`. The first policy that matches is used.

To give an example, here is how the interface on my affected system got changed:
```
$ NET_NAMING_SCHEME=v239 udevadm test-builtin net_id /sys/class/net/enp1s0
Load module index
Parsed configuration file /nix/store/6snycpaz9zrs5m7xz6dixl1nl0ngdrma-systemd-243/lib/systemd/network/99-default.link
Created link configuration context.
Using interface naming scheme 'v239'.
ID_NET_NAMING_SCHEME=v239
ID_NET_NAME_MAC=enx00224d8741dd
ID_OUI_FROM_DATABASE=MITAC INTERNATIONAL CORP.
ID_NET_NAME_PATH=enp1s0
Unload module index
Unloaded link configuration context.
$ NET_NAMING_SCHEME=v243 udevadm test-builtin net_id /sys/class/net/enp1s0
Load module index
Parsed configuration file /nix/store/6snycpaz9zrs5m7xz6dixl1nl0ngdrma-systemd-243/lib/systemd/network/99-default.link
Created link configuration context.
Using interface naming scheme 'v243'.
ID_NET_NAMING_SCHEME=v243
ID_NET_NAME_MAC=enx00224d8741dd
ID_OUI_FROM_DATABASE=MITAC INTERNATIONAL CORP.
ID_NET_NAME_ONBOARD=eno0
ID_NET_NAME_PATH=enp1s0
Unload module index
Unloaded link configuration context.
```
You can see that `ID_NET_NAME_PATH` stayed the same, but v243 added `ID_NET_NAME_ONBOARD` and looking at `/run/current-system/sw/lib/systemd/network/99-default.link`:
```
NamePolicy=keep kernel database onboard slot path
```
we can see that `onboard` is listed before `path` meaning `ID_NET_NAME_ONBOARD` is chosen before `ID_NET_NAME_PATH`.
